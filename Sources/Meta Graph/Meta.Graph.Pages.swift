public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func list(
                fields: Meta.Graph.Fields<Meta.Graph.Page.Field>,
                limit: Int?,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.List<Meta.Graph.Page>

            func retrieve(
                id: Meta.Graph.Page.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Page.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Page
        }
    }
}

extension Meta.Graph.Pages: HTTP.Interface {}
