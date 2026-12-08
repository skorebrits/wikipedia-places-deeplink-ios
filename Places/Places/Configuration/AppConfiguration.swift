import Foundation

enum AppConfiguration {

    static let locationsURL = url(forInfoDictionaryKey: "LocationsURL")

    private static func url(forInfoDictionaryKey key: String) -> URL {
        guard
            let value = Bundle.main.object(forInfoDictionaryKey: key) as? String,
            let url = URL(string: value),
            url.scheme != nil
        else {
            fatalError("\(key) is missing or invalid. Check the .xcconfig of the current build configuration.")
        }
        return url
    }
}
