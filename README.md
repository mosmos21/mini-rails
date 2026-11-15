# mini-rails

Rails の小さなサブセットを、Web サーバーから自分で作るリポジトリです。アドベントカレンダー「ゼロから作る Rails ── 小さな Rails を組み立てて、本物の仕組みを理解する」のコードを置いています。

- TCPServer で待ち受ける Web サーバー（Kitty）
- `config.ru` を読む Rack の Builder（MiniRack）
- ルーティング、コントローラーとビュー、PStore を使ったモデル、`has_many`、`before_action` を持つ小さな Rails（MiniRails）
- その上で動く Todo アプリ

依存 gem はありません。Ruby の標準ライブラリだけで動きます。

## 動かし方

Ruby 4.0 で確かめています。

```console
$ bin/rails db:schema:load
$ bin/rails db:seed
$ bin/rails server
```

ブラウザで http://localhost:3000/todos を開きます。サーバーを起動したまま、別の端末で `bin/check` を流すと、ひととおりの動作を確かめられます。

## 各回のコード

記事の回ごとに、その時点のコードにタグを打っています。

| タグ | 内容 |
|---|---|
| [day-01](../../tree/day-01) | TCPServer で待ち受けてリクエストを読む |
| [day-02](../../tree/day-02) | env を作って app を呼び、レスポンスを書く |
| [day-03](../../tree/day-03) | MiniRack::Builder と config.ru でミドルウェアを積む |
| [day-04](../../tree/day-04) | Kitty を HttpRequest / RequestEnv / Server に分け、400 / 500 / 切断を扱う |
| [day-05](../../tree/day-05) | MiniRails::Application と inherited で、アプリのクラスと root を決める |
| [day-06](../../tree/day-06) | ミドルウェアのスタックと config.middleware.use、Logger |
| [day-07](../../tree/day-07) | bin/rails とコマンドの探索、bin/rails server |
| [day-08](../../tree/day-08) | routes.draw の DSL と RouteSet で、メソッドとパスが合うルートを選ぶ |
| [day-09](../../tree/day-09) | :id のパスと path parameters、RoutingError を 404 にし、bin/rails middleware で一覧にする |
| [day-10](../../tree/day-10) | Inflector と String の core_ext、bin/rails routes |
| [day-11](../../tree/day-11) | ルートからコントローラーのアクションを呼び、Response で返す |
| [day-12](../../tree/day-12) | params と ERB の描画、暗黙の render、redirect_to |
| [day-13](../../tree/day-13) | レイアウトと HTML エスケープ（SafeBuffer と Template） |
| [day-14](../../tree/day-14) | Schema.define の DSL と、PStore アダプターの create_table |
| [day-15](../../tree/day-15) | Rake もどきのタスクで db:schema:load、bin/rails console |
| [day-16](../../tree/day-16) | 構文木のノードと、アダプターの columns / insert |
| [day-17](../../tree/day-17) | select_all と Equality、Column#cast、モデルの table_name / columns |
| [day-18](../../tree/day-18) | モデルの属性: define_attribute_methods、assign_attributes、UnknownAttributeError |
| [day-19](../../tree/day-19) | save / create / instantiate（create_or_update と allocate）と update |
| [day-20](../../tree/day-20) | Relation（where / spawn / records / Enumerable）と find、RecordNotFound を 404 にする |
| [day-21](../../tree/day-21) | Todo アプリをモデルにつなぎ（db:seed）、Module#autoload で app を読み込む |
| [day-22](../../tree/day-22) | Task と has_many（Reflection と todo.tasks の Relation） |
| [day-23](../../tree/day-23) | show にタスクを並べ、Relation#create（scope_for_create）と POST /todos/:todo_id/tasks で足す |
| [day-24](../../tree/day-24) | before_action（only: と performed? で止める）、完了済みの todo にタスクを足せなくする |
| [day-25](../../tree/day-25) | MethodOverride と PATCH で完了を切り替える（ちょうど 1500 行） |

`bonus/puma` ブランチは番外編です。Kitty の代わりに Puma で動かせるようにしています（`gem install puma` が要ります）。

## ライセンス

[MIT](LICENSE)
