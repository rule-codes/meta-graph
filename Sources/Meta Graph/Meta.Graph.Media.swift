public import JSON
public import JSON_Macros

extension Meta.Graph {
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var permalink: IETF.RFC.`3986`.URI?
        public var caption: String?
        // swift-linter:disable:next raw concept
        // REASON: the Graph API writes an offset without a colon (2026-12-04T22:08:46+0000), which is ISO 8601 but not RFC 3339, so it is kept as Facebook gives it.
        public var timestamp: String?

        // swift-linter:disable:next raw concept
        // REASON: the Graph API writes an offset without a colon (2026-12-04T22:08:46+0000), which is ISO 8601 but not RFC 3339, so it is kept as Facebook gives it.
        public init(id: ID, permalink: IETF.RFC.`3986`.URI? = nil, caption: String? = nil, timestamp: String? = nil) {
            self.id = id
            self.permalink = permalink
            self.caption = caption
            self.timestamp = timestamp
        }
    }
}
