import Foundation

func printJSON(for pushPayload: LiveActivityPushNotification) throws {
    let encoder = JSONEncoder()
    encoder.dateEncodingStrategy = .secondsSince1970

    let jsonData = try encoder.encode(pushPayload)

    try print(jsonData.prettyPrintedJSONString)
}


extension JSONEncoder {
    static func liveActivityEncoder(debug: Bool) -> JSONEncoder {
        let encoder = JSONEncoder()
        if debug {
            encoder.dateEncodingStrategy = .iso8601
        } else {
            // This is important to ensure
            // LiveActivities work well with the dates
            // passed to the console
            encoder.dateEncodingStrategy = .secondsSince1970
        }
        return encoder
    }
}
