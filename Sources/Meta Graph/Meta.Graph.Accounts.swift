public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                id: Meta.Graph.Account.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Account.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Account
        }
    }
}

extension Meta.Graph.Accounts: HTTP.Interface {}
