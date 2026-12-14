import Foundation

public final class ChannelsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns the status of the Chatwoot channel. Used as a lightweight health/verification endpoint.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.getChatwootChannelStatus(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getChatwootChannelStatus(id: String, requestOptions: RequestOptions? = nil) async throws -> GetChatwootChannelStatusResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/chatwoot",
            requestOptions: requestOptions,
            responseType: GetChatwootChannelStatusResponse.self
        )
    }

    /// Receives Chatwoot Agent Bot webhook events for the channel. Chatwoot owns the messaging inbox (Facebook, website widget, and others). This Agent replies through the Chatwoot API and maps native bot handoff to conversation pause/resume. Requests are verified via the `X-Chatwoot-Signature` HMAC-SHA256 header using the configured webhook secret unless an `api_key` is present and no secret is set. The route acknowledges immediately (Chatwoot times out in about 5 seconds) and processes events asynchronously.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveChatwootWebhook(
    ///         channelId: "91",
    ///         chatwootSignature: "sha256=2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824",
    ///         chatwootTimestamp: "1710000000",
    ///         request: .init(
    ///             event: "message_created",
    ///             id: 9001,
    ///             content: .value("Hello from Messenger"),
    ///             messageType: "incoming",
    ///             private: false,
    ///             account: ChatwootWebhookPayloadAccount(
    ///                 id: 7
    ///             ),
    ///             sender: ChatwootWebhookPayloadSender(
    ///                 id: 55,
    ///                 name: "Pat",
    ///                 type: "contact"
    ///             ),
    ///             conversation: ChatwootWebhookPayloadConversation(
    ///                 id: 42,
    ///                 status: "pending",
    ///                 account: ChatwootWebhookPayloadConversationAccount(
    ///                     id: 7
    ///                 ),
    ///                 meta: ChatwootConversationMeta(
    ///                     assigneeType: "AgentBot",
    ///                     sender: ChatwootConversationMetaSender(
    ///                         id: 55,
    ///                         name: "Pat"
    ///                     )
    ///                 )
    ///             )
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter channelId: The channel id
    /// - Parameter chatwootSignature: `sha256=` plus hex HMAC-SHA256 of `{timestamp}.{rawBody}` keyed with the Agent Bot webhook secret. Required when the webhook URL does not include an api_key, and whenever a webhook secret is configured.
    /// - Parameter chatwootTimestamp: Unix timestamp used in the HMAC payload.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveChatwootWebhook(channelId: String, chatwootSignature: String? = nil, chatwootTimestamp: String? = nil, request: Requests.ChatwootWebhookPayload, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(channelId)/chatwoot",
            headers: [
                "X-Chatwoot-Signature": chatwootSignature, 
                "X-Chatwoot-Timestamp": chatwootTimestamp
            ],
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Returns the status of the Manychat channel. Used as a lightweight health/verification endpoint.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.getManychatChannelStatus(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getManychatChannelStatus(id: String, requestOptions: RequestOptions? = nil) async throws -> GetManychatChannelStatusResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/manychat",
            requestOptions: requestOptions,
            responseType: GetManychatChannelStatusResponse.self
        )
    }

    /// Receives a Manychat External Request for the channel. Manychat owns the contact on Instagram, Messenger, WhatsApp, or Telegram. This Agent replies with Manychat sendContent. Requests are verified with `X-Manychat-Webhook-Secret` when a webhook secret is configured. Otherwise the webhook URL must include an `api_key`. The route acknowledges immediately and processes the message asynchronously. Empty text is ignored.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveManychatWebhook(
    ///         channelId: "91",
    ///         manychatWebhookSecret: "manychat-webhook-secret",
    ///         request: .init(
    ///             subscriberId: ManychatWebhookPayloadSubscriberId.int(
    ///                 123456789
    ///             ),
    ///             lastInputText: "Hello from Manychat"
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter channelId: The channel id
    /// - Parameter manychatWebhookSecret: Shared secret from the channel's Webhook Secret field. Required whenever that field is set, including when the URL already has an api_key.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveManychatWebhook(channelId: String, manychatWebhookSecret: String? = nil, request: Requests.ManychatWebhookPayload, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(channelId)/manychat",
            headers: [
                "X-Manychat-Webhook-Secret": manychatWebhookSecret
            ],
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Returns the status of the Discord channel. Used as a lightweight health/verification endpoint.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.getDiscordChannelStatus(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getDiscordChannelStatus(id: String, requestOptions: RequestOptions? = nil) async throws -> GetDiscordChannelStatusResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/discord",
            requestOptions: requestOptions,
            responseType: GetDiscordChannelStatusResponse.self
        )
    }

    /// Receives Discord interaction callbacks for the channel. Requests are verified via Ed25519 signature headers; unsigned or invalid requests are rejected. Payload shape is defined by Discord.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveDiscordInteraction(
    ///         id: "id",
    ///         signatureEd25519: "x-signature-ed25519",
    ///         signatureTimestamp: "x-signature-timestamp",
    ///         request: [
    ///             "key": .string("value")
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter signatureEd25519: Discord request signature (hex).
    /// - Parameter signatureTimestamp: Discord request timestamp.
    /// - Parameter request: Discord interaction payload.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveDiscordInteraction(id: String, signatureEd25519: String, signatureTimestamp: String, request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/discord",
            headers: [
                "x-signature-ed25519": signatureEd25519, 
                "x-signature-timestamp": signatureTimestamp
            ],
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Returns the status of the LINE channel. Used as a lightweight health/verification endpoint.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.getLineChannelStatus(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getLineChannelStatus(id: String, requestOptions: RequestOptions? = nil) async throws -> GetLineChannelStatusResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/line",
            requestOptions: requestOptions,
            responseType: GetLineChannelStatusResponse.self
        )
    }

    /// Receives LINE Messaging API webhook events for the channel. Requests are verified via the `x-line-signature` HMAC-SHA256 (Base64) header using the channel secret unless an `api_key` is present. Payload shape is defined by LINE. The route acknowledges quickly and processes text `message` and `follow` events asynchronously.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveLineWebhook(
    ///         id: "id",
    ///         request: [
    ///             "key": .string("value")
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter lineSignature: Base64-encoded HMAC-SHA256 of the raw body keyed with the LINE channel secret. Required when the webhook URL does not include an api_key.
    /// - Parameter request: LINE webhook payload (`destination` + `events`).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveLineWebhook(id: String, lineSignature: String? = nil, request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/line",
            headers: [
                "x-line-signature": lineSignature
            ],
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Handles the Meta webhook verification handshake, echoing `hub.challenge` when `hub.verify_token` matches the channel's configured token.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.verifyFacebookWebhook(
    ///         id: "id",
    ///         hubMode: .subscribe,
    ///         hubVerifyToken: "hub.verify_token"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func verifyFacebookWebhook(id: String, hubMode: VerifyFacebookWebhookRequestHubMode, hubVerifyToken: String, hubChallenge: String? = nil, requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/facebook",
            queryParams: [
                "hub.mode": .string(hubMode.rawValue), 
                "hub.verify_token": .string(hubVerifyToken), 
                "hub.challenge": hubChallenge.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: String.self
        )
    }

    /// Receives Facebook/Messenger (and Instagram-style) message events for the channel. Payload shape is defined by Meta.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveFacebookMessage(
    ///         id: "id",
    ///         request: [
    ///             "key": .string("value")
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter request: Meta webhook payload.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveFacebookMessage(id: String, request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/facebook",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Returns a static HTML privacy policy page for the Instagram integration.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.getInstagramPrivacyPolicy(id: "id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getInstagramPrivacyPolicy(id: String, requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/instagram/privacy",
            requestOptions: requestOptions,
            responseType: String.self
        )
    }

    /// Receives Telegram bot update events for the channel. Non-message updates are acknowledged and ignored. Payload shape is defined by Telegram.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveTelegramUpdate(
    ///         id: "id",
    ///         request: [
    ///             "key": .string("value")
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter request: Telegram update payload.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveTelegramUpdate(id: String, request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/telegram",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Receives inbound Twilio messages for the channel as form-encoded data. Payload fields are defined by Twilio.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveTwilioMessage(
    ///         id: "id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveTwilioMessage(id: String, request: Requests.ReceiveTwilioMessageRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/twilio",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Handles the Meta WhatsApp Cloud API webhook verification handshake. Requires an `api_key` query parameter or `x-api-key` header, then echoes `hub.challenge` when `hub.verify_token` matches the channel's configured token.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.verifyWhatsAppWebhook(
    ///         id: "id",
    ///         hubMode: .subscribe,
    ///         hubVerifyToken: "hub.verify_token"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func verifyWhatsAppWebhook(id: String, hubMode: VerifyWhatsAppWebhookRequestHubMode, hubVerifyToken: String, hubChallenge: String? = nil, requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/channels/\(id)/whatsapp",
            queryParams: [
                "hub.mode": .string(hubMode.rawValue), 
                "hub.verify_token": .string(hubVerifyToken), 
                "hub.challenge": hubChallenge.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: String.self
        )
    }

    /// Receives WhatsApp Cloud API message events for the channel. Payload shape is defined by Meta. An `api_key` query parameter or `x-api-key` header is required. Signature verification via `x-hub-signature-256` is also required when the channel has an App Secret configured.
    ///
    /// ```swift
    /// import Foundation
    /// import Apologist
    ///
    /// private func main() async throws {
    ///     let client = ApologistAgentClient(apiKey: "<value>")
    ///
    ///     _ = try await client.channels.receiveWhatsAppMessage(
    ///         id: "id",
    ///         request: [
    ///             "key": .string("value")
    ///         ]
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The channel id
    /// - Parameter hubSignature256: Meta `sha256=<hex>` HMAC of the raw body keyed with the WhatsApp App Secret. Required when the channel has an App Secret configured.
    /// - Parameter request: WhatsApp Cloud API webhook payload (`entry` + `changes`).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func receiveWhatsAppMessage(id: String, hubSignature256: String? = nil, request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/channels/\(id)/whatsapp",
            headers: [
                "x-hub-signature-256": hubSignature256
            ],
            body: request,
            requestOptions: requestOptions
        )
    }
}