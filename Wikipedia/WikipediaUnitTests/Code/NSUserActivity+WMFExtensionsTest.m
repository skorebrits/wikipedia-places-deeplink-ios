#import <XCTest/XCTest.h>
#import "NSUserActivity+WMFExtensions.h"

@interface NSUserActivity_WMFExtensions_wmf_activityForWikipediaScheme_Test : XCTestCase
@end

@implementation NSUserActivity_WMFExtensions_wmf_activityForWikipediaScheme_Test

- (void)testURLWithoutWikipediaSchemeReturnsNil {
    NSURL *url = [NSURL URLWithString:@"http://www.foo.com"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertNil(activity);
}

- (void)testInvalidArticleURLReturnsNil {
    NSURL *url = [NSURL URLWithString:@"wikipedia://en.wikipedia.org/Foo"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertNil(activity);
}

- (void)testArticleURL {
    NSURL *url = [NSURL URLWithString:@"wikipedia://en.wikipedia.org/wiki/Foo"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypeLink);
    XCTAssertEqualObjects(activity.webpageURL.absoluteString, @"https://en.wikipedia.org/wiki/Foo");
}

// Existing links and activities use "explore", so it must keep opening Home.
- (void)testLegacyExploreURLOpensHome {
    NSURL *url = [NSURL URLWithString:@"wikipedia://explore"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypeHome);
}

- (void)testHomeURL {
    NSURL *url = [NSURL URLWithString:@"wikipedia://home"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypeHome);
}

- (void)testSavedURL {
    NSURL *url = [NSURL URLWithString:@"wikipedia://saved"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypeSavedPages);
}

- (void)testSearchURL {
    NSURL *url = [NSURL URLWithString:@"wikipedia://en.wikipedia.org/w/index.php?search=dog"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypeLink);
    XCTAssertEqualObjects(activity.webpageURL.absoluteString,
                          @"https://en.wikipedia.org/w/index.php?search=dog&title=Special:Search&fulltext=1");
}

- (void)testPlacesURLWithArticle {
    NSString *testURLString = @"http://www.test.com";
    NSURLComponents *components = [NSURLComponents new];
    components.scheme = @"wikipedia";
    components.host = @"places";
    components.queryItems = @[[NSURLQueryItem queryItemWithName:@"WMFArticleURL" value:testURLString]];
    NSURL *url = components.URL;
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypePlaces);
    XCTAssertEqualObjects(activity.webpageURL.absoluteString, testURLString);
    XCTAssertFalse(CLLocationCoordinate2DIsValid(activity.wmf_searchCoordinate));
}

- (void)testPlacesURLWithCoordinates {
    NSNumber *longitude = @(-5.1);
    NSNumber *latitude = @(77.1);
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"wikipedia://places?lon=%.6f&lat=%.6f", longitude.doubleValue, latitude.doubleValue]];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypePlaces);
    CLLocationCoordinate2D coordinate = activity.wmf_searchCoordinate;
    XCTAssertTrue(CLLocationCoordinate2DIsValid(coordinate));
    XCTAssertEqualWithAccuracy(coordinate.latitude, latitude.doubleValue, 1e-6);
    XCTAssertEqualWithAccuracy(coordinate.longitude, longitude.doubleValue, 1e-6);
}

// The limits themselves are valid coordinates.
- (void)testPlacesURLWithBoundaryCoordinates {
    NSURL *url = [NSURL URLWithString:@"wikipedia://places?lat=90&lon=-180"];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypePlaces);
    CLLocationCoordinate2D coordinate = activity.wmf_searchCoordinate;
    XCTAssertTrue(CLLocationCoordinate2DIsValid(coordinate));
    XCTAssertEqual(coordinate.latitude, 90);
    XCTAssertEqual(coordinate.longitude, -180);
}

- (void)testPlacesURLWithArticleAndCoordinates {
    NSString *testURLString = @"http://www.test.com";
    NSURLComponents *components = [NSURLComponents new];
    components.scheme = @"wikipedia";
    components.host = @"places";
    components.queryItems = @[
        [NSURLQueryItem queryItemWithName:@"WMFArticleURL" value:testURLString],
        [NSURLQueryItem queryItemWithName:@"lat" value:@"52.37"],
        [NSURLQueryItem queryItemWithName:@"lon" value:@"4.89"]
    ];
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:components.URL];
    XCTAssertEqual(activity.wmf_type, WMFUserActivityTypePlaces);
    XCTAssertEqualObjects(activity.webpageURL.absoluteString, testURLString);
    CLLocationCoordinate2D coordinate = activity.wmf_searchCoordinate;
    XCTAssertTrue(CLLocationCoordinate2DIsValid(coordinate));
    XCTAssertEqualWithAccuracy(coordinate.latitude, 52.37, 1e-6);
    XCTAssertEqualWithAccuracy(coordinate.longitude, 4.89, 1e-6);
}

- (void)testPlacesURLWithIncorrectComponents {
    NSArray<NSURL *> *urls = @[
        // Missing value
        [NSURL URLWithString:@"wikipedia://places?lon=10.1"],
        [NSURL URLWithString:@"wikipedia://places?lat=10.1"],
        [NSURL URLWithString:@"wikipedia://places?lon=&lat=22"],
        // Not a number
        [NSURL URLWithString:@"wikipedia://places?lon=abc&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=5.0&lat=abc"],
        // Badly formed number
        [NSURL URLWithString:@"wikipedia://places?lon=1.2.3&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=.&lat=-"],
        [NSURL URLWithString:@"wikipedia://places?lon=5-2&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=52,37&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=%2052&lat=22"], // " 52"
        // Out of range
        [NSURL URLWithString:@"wikipedia://places?lon=180.5&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=-180.5&lat=22"],
        [NSURL URLWithString:@"wikipedia://places?lon=5.0&lat=90.5"],
        [NSURL URLWithString:@"wikipedia://places?lon=5.0&lat=-90.5"]
    ];

    for (NSURL *url in urls) {
        NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:url];
        XCTAssertEqual(activity.wmf_type, WMFUserActivityTypePlaces, @"%@", url);
        XCTAssertFalse(CLLocationCoordinate2DIsValid(activity.wmf_searchCoordinate), @"%@", url);
    }
}

// Activities that are not a Places deep link have no coordinate.
- (void)testSearchCoordinateIsInvalidForOtherActivities {
    NSUserActivity *activity = [NSUserActivity wmf_activityForWikipediaScheme:[NSURL URLWithString:@"wikipedia://home"]];
    XCTAssertFalse(CLLocationCoordinate2DIsValid(activity.wmf_searchCoordinate));
}

@end
