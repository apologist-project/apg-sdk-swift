import Foundation

extension Requests {
    public struct ManychatWebhookPayload: Codable, Hashable, Sendable {
        /// Manychat subscriber id. The Agent stores this as the contact.
        public let subscriberId: ManychatWebhookPayloadSubscriberId?
        /// The contact's latest message. Empty text is ignored.
        public let lastInputText: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            subscriberId: ManychatWebhookPayloadSubscriberId? = nil,
            lastInputText: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.subscriberId = subscriberId
            self.lastInputText = lastInputText
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subscriberId = try container.decodeIfPresent(ManychatWebhookPayloadSubscriberId.self, forKey: .subscriberId)
            self.lastInputText = try container.decodeIfPresent(String.self, forKey: .lastInputText)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.subscriberId, forKey: .subscriberId)
            try container.encodeIfPresent(self.lastInputText, forKey: .lastInputText)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case subscriberId = "subscriber_id"
            case lastInputText = "last_input_text"
        }
    }
}