public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Graph.Upload.Video: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "video-upload"
        Meta.Graph.version
        \.id
        HTTP.Header.Field<HTTP.Router.Request, Meta.Graph.Upload.Authorization>(.authorization)
        HTTP.Header.Field<HTTP.Router.Request, Meta.Graph.Upload.File>(Meta.Graph.Upload.File.field)
    }
}
