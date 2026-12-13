public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func token(_ grant: Meta.Graph.Grant) async throws(Meta.Graph.Failure) -> Meta.Graph.Token
        }
    }
}

extension Meta.Graph.Tokens: HTTP.Interface {}
