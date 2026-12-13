public import Meta_Graph

extension Meta.Graph.Containers {
    public static var invented: Self {
        Self(
            create: { input throws(Meta.Graph.Failure) in
                Meta.Graph.Reference(id: Meta.Graph.Container.ID("container_" + input.account.description))
            },
            retrieve: { input throws(Meta.Graph.Failure) in
                Meta.Graph.Container(id: input.id, status: "FINISHED", reason: "Finished: Media has been uploaded and it is ready to be published.")
            },
            publish: { input throws(Meta.Graph.Failure) in
                Meta.Graph.Reference(id: Meta.Graph.Media.ID("media_" + input.creation.container.description))
            }
        )
    }
}
