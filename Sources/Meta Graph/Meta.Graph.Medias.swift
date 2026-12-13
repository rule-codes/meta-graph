public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Medias: Medias.Interface, Sendable {
        public protocol Interface {
            func list(
                account: Meta.Graph.Account.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Media.Field>,
                limit: Int?,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.List<Meta.Graph.Media>

            func retrieve(
                id: Meta.Graph.Media.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Media.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Media
        }
    }
}

extension Meta.Graph.Medias: HTTP.Interface {}
