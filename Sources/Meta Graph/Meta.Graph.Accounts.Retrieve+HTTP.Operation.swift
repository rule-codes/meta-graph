public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Graph.Accounts.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Meta.Graph.version
        \.id
        HTTP.Query.Field<Meta.Graph.Fields<Meta.Graph.Account.Field>>("fields")
        HTTP.Bearer()
    }
}
