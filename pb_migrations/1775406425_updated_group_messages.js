/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_4124649342")

  // add field
  collection.fields.addAt(5, new Field({
    "cascadeDelete": false,
    "collectionId": "pbc_4124649342",
    "hidden": false,
    "id": "relation3803249643",
    "maxSelect": 1,
    "minSelect": 0,
    "name": "reply_to",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "relation"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_4124649342")

  // remove field
  collection.fields.removeById("relation3803249643")

  return app.save(collection)
})
