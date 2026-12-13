public import Meta_Graph

extension Meta.Graph.Pages {
    public static func holding(_ pages: [Meta.Graph.Page]) -> Self {
        Self(
            list: { input throws(Meta.Graph.Failure) in
                Meta.Graph.List(data: Array(pages.prefix(input.limit ?? 25)))
            },
            retrieve: { input throws(Meta.Graph.Failure) in
                guard let page = pages.first(where: { $0.id == input.id }) else { throw .missing }
                return page
            }
        )
    }
}
