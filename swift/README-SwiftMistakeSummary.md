# One Swift mistake everyone should stop making today — 要約（日本語）

出典: https://www.hackingwithswift.com/articles/280/one-swift-mistake-everyone-should-stop-making-today

TL;DR: Swift の文字列操作で Objective-C ブリッジされたメソッド `replacingOccurrences(of:with:)` を使うのは避け、代わりに Swift ネイティブの `replacing(_:with:)` を使うべき、という注意喚起記事です。

主な教訓と学び

- 問題の核心

  - `replacingOccurrences(of:with:)` は Objective-C の NSString 系メソッドとしてブリッジされるため、Unicode（特に絵文字や合成文字）に関する扱いが Swift ネイティブの挙動と異なる。
  - 絵文字は複数の Unicode スカラ（例えば地域を表す Regional Indicator Symbols の組み合わせ）で構成されるため、単純にスカラーやバイト単位で操作すると、意図しない分割や入れ替わりが発生する。
  - その結果、存在しない置換や奇妙な文字列変化（例: "🇨🇦🇺🇸" に対して想定外の結果が出る）が起きることがある。

- 解決策
  - Swift のネイティブ API（記事では `replacing(_:with:)`）を使用すると、Swift の Unicode 安全性（grapheme cluster 単位の扱い）に従って正しく振る舞う。
  - 絵文字や合成文字を扱う操作にはユニットテストを用意し、意図しない変換が発生しないことを確認する。

以下は整理されたポイントと実務での注意点です。

## 要点

- 小さな API の差でも、Unicode を扱う場面では重大なバグにつながる。
- Objective-C ブリッジ経由の NSString 系 API は Swift の文字列セマンティクス（表示上の文字＝ grapheme cluster）を必ずしも尊重しない。
- 絵文字や地域を示すインジケーターなど複合的な文字列を扱うときは Swift ネイティブ API を優先する。

## 実務で意識すべきチェックリスト

- 文字列の置換・分割をする前に、入力に絵文字や合成文字が含まれる可能性があるかを評価する。
- 置換処理を追加する際は、少なくとも絵文字を含むケースを網羅する単体テストを用意する。
- Foundation（NSString 系）を使うときは、そのメソッドがブリッジ経由かどうかを確認し、必要なら Swift ネイティブの代替を検討する。

## 参考コード（簡潔）

```swift
// 問題になり得るコード（Objective-C ブリッジの影響を受ける場合がある）
let vacation = "🇨🇦🇺🇸"
// 古い/ブリッジ経由の実装だと、存在しない置換が発生することがある
print(vacation.replacingOccurrences(of: "🇦🇺", with: "🇳🇮"))

// 推奨される Swift ネイティブの実装
// Swift のバージョンや環境によっては API 名が異なる場合があるので、利用する Swift のドキュメントを確認してください。
// 例（記事で紹介されている場合）:
// print(vacation.replacing("🇦🇺", with: "🇳🇮")) // 意図した通りの結果になる
```

## まとめ

Objective-C ブリッジされたメソッドと Swift ネイティブ API の違いを把握しておくだけで、国際化（i18n）や絵文字を扱うアプリでの致命的なバグを防げます。文字列操作をするときはまず API の由来（Swift ネイティブか Foundation 由来か）を確認し、必要に応じて Swift 側の代替手段を選んでください。

出典: Paul Hudson, "One Swift mistake everyone should stop making today", Hacking with Swift
