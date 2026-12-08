//
//  LocationAPIModel.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

struct LocationAPIModel: Decodable {
    let name: String?
    let lat: Double
    let long: Double
}
