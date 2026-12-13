public import Meta_Graph

extension Meta.Graph.Media {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: ID("media_\(number)"),
            permalink: IETF.RFC.`3986`.URI(unchecked: "https://www.instagram.com/reel/\(number)/"),
            caption: "Film \(number)",
            timestamp: "2026-12-04T22:08:46+0000"
        )
    }
}
