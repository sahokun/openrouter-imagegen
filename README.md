# openrouter-imagegen

[OpenRouter](https://openrouter.ai/) の画像生成 API をシェルから呼び出すスクリプト。モデルは `sourceful/riverflow-v2-pro` を使う。

OpenRouter と Sourceful の公式ツールではない。

## 必要なもの

- `sh`、`curl`、`jq`、`base64`
- OpenRouter の API キー（環境変数 `OPENROUTER_API_KEY`）

## 使い方

```sh
export OPENROUTER_API_KEY="<your-api-key>"
sh imagegen.sh "a watercolor painting of a river"
```

実行するたびに、OpenRouter の利用料金がかかる。

カレントディレクトリに次の 2 つのファイルができる。

| ファイル | 内容 |
|---|---|
| `sourceful-riverflow-v2-pro_<日時>.json` | API の応答 |
| `sourceful-riverflow-v2-pro_<日時>.webp` | 生成した画像 |

画像の拡張子は `.webp` で固定しているため、実際の画像形式と一致しないことがある。

## ライセンス

[MIT](LICENSE)
