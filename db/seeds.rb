# frozen_string_literal: true

Todo.create(title: "牛乳を買う", done: false)
Todo.create(title: "Rack の SPEC を読み直す", done: false)
Todo.create(title: "Router の記事を書く", done: true)

Task.create(todo_id: 1, title: "牛乳を選ぶ")
Task.create(todo_id: 1, title: "レジに並ぶ")
Task.create(todo_id: 2, title: "SPEC.rdoc を開く")
Task.create(todo_id: 2, title: "env の項目を確かめる")
Task.create(todo_id: 2, title: "body の決まりを読む")
