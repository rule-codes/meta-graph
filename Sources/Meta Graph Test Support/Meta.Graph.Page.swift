public import Meta_Graph

extension Meta.Graph.Page {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: ID("page_\(number)"),
            name: "Page \(number)",
            token: "page-token-\(number)",
            instagram: .init(id: Meta.Graph.Account.ID("account_\(number)"))
        )
    }
}
