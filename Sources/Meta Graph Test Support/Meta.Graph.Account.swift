public import Meta_Graph

extension Meta.Graph.Account {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("account_\(number)"), username: "account\(number)")
    }
}
