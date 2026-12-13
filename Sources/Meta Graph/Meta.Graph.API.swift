public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Graph {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: Meta.Graph.Tokens { get }
            var pages: Meta.Graph.Pages { get }
            var accounts: Meta.Graph.Accounts { get }
            var reels: Meta.Graph.Reels { get }
            var containers: Meta.Graph.Containers { get }
            var media: Meta.Graph.Medias { get }
        }
    }
}

extension Meta.Graph.API: HTTP.Interface {}
