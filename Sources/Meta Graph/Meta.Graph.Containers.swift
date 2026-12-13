public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            func create(
                account: Meta.Graph.Account.ID,
                _ container: Meta.Graph.Container.Create,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Reference<Meta.Graph.Container.ID>

            func retrieve(
                id: Meta.Graph.Container.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Container.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Container

            func publish(
                account: Meta.Graph.Account.ID,
                _ creation: Meta.Graph.Creation<Meta.Graph.Container.ID>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Reference<Meta.Graph.Media.ID>
        }
    }
}

extension Meta.Graph.Containers: HTTP.Interface {}
