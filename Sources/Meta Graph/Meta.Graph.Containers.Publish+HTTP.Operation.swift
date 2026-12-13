public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Graph.Containers.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Meta.Graph.version
        \.account
        "media_publish"
        HTTP.Body.form(Meta.Graph.Creation<Meta.Graph.Container.ID>.self)
        HTTP.Bearer()
    }
}
