public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Reels: Reels.Interface, Sendable {
        public protocol Interface {
            func step(
                page: Meta.Graph.Page.ID,
                _ step: Meta.Graph.Reel.Step,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Reel.Step.Outcome

            func retrieve(
                id: Meta.Graph.Reel.ID,
                fields: Meta.Graph.Fields<Meta.Graph.Reel.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Graph.Failure) -> Meta.Graph.Reel
        }
    }
}

extension Meta.Graph.Reels: HTTP.Interface {}
