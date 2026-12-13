public import Meta_Graph

extension Meta.Graph.Medias {
    public static func holding(_ media: [Meta.Graph.Media]) -> Self {
        Self(
            list: { input throws(Meta.Graph.Failure) in
                Meta.Graph.List(data: Array(media.prefix(input.limit ?? 25)))
            },
            retrieve: { input throws(Meta.Graph.Failure) in
                guard let post = media.first(where: { $0.id == input.id }) else { throw .missing }
                return post
            }
        )
    }
}
