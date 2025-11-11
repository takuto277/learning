// SwiftMistakeSummary.swift
// 簡単な解説と例をコメントでまとめたファイル
// 出典: https://www.hackingwithswift.com/articles/280/one-swift-mistake-everyone-should-stop-making-today

import Foundation

/*
 まとめ（日本語）
 - Objective-C ブリッジされた文字列メソッド（例: replacingOccurrences(of:with:)）は
   Unicode（特に絵文字や合成文字）に対する扱いが Swift ネイティブ実装と異なる場合がある。
 - 可能なら Swift ネイティブの API（記事では replacing(_:with:) を推奨）を使う。
 - 絵文字や国際化文字を扱う箇所はユニットテストで挙動確認を行う。
*/

// --- 実用的なコード例（説明用） ---
let vacation = "🇨🇦🇺🇸"

// 注意: 下の行は実行環境や Swift のバージョン、ブリッジ挙動によって結果が異なる可能性があります。
// 古いブリッジ経由の実装だと、存在しない置換が発生して意図しない結果になることがある。
print("replacingOccurrences ->", vacation.replacingOccurrences(of: "🇦🇺", with: "🇳🇮"))

// 記事で推奨される Swift ネイティブの置換（可能な場合）
// こちらは Swift のグラフェム（表示文字）を尊重して動作するため、絵文字まわりの安全性が高い。
// （注）Swift のバージョンによって API がない場合があります。プロジェクトの Swift バージョンで動作するか確認してください。
// print("replacing ->", vacation.replacing("🇦🇺", with: "🇳🇮"))

// 推奨ワークフロー
// - 文字列操作が必要な箇所で絵文字や複合文字を扱う可能性があれば、まず小さな実験コードとテストを追加する。
// - 可能なら Swift ネイティブ API を使い、Objective-C ブリッジに頼らない実装を選ぶ。

// 余談: もし低レベルで Unicode を扱う必要があるなら、Character や String の Unicode スカラー、grapheme cluster の知識を深めるとよい。
