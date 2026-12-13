public import Meta_Graph

extension Meta.Graph.Accounts {
    public static func holding(_ accounts: [Meta.Graph.Account]) -> Self {
        Self(retrieve: { input throws(Meta.Graph.Failure) in
            guard let account = accounts.first(where: { $0.id == input.id }) else { throw .missing }
            return account
        })
    }
}
