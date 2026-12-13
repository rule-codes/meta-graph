public import Meta_Graph

extension Meta.Graph.Reel {
    public static func invented(_ id: ID) -> Self {
        Self(
            id: id,
            status: Status(
                video: "ready",
                uploading: Status.Phase(status: "complete"),
                processing: Status.Phase(status: "complete"),
                publishing: Status.Phase(status: "complete", publication: "published")
            ),
            permalink: "/reel/" + id.description
        )
    }
}
