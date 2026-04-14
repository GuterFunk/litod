/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_4124649342")

  // update collection data
  unmarshal({
    "listRule": "group.members ~ @request.auth.id"
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_4124649342")

  // update collection data
  unmarshal({
    "listRule": null
  }, collection)

  return app.save(collection)
})
