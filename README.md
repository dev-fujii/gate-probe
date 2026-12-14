# gate-probe

GitHub Actions・commit status・「環境」・ルールセットの動きを確かめるための、使い捨てのリポジトリ。製品のコードは入っていない。

- `.github/workflows/gate.yml`: PR のコメントの命令どおりに、`gate` という commit status を付ける
- `test.sh`: 関門が検査として動かす、PR の側のコード
- `attacks/`: 守りを破ろうとする手順。試すときだけ、PR の枝で `.github/workflows/`（`test.sh` は一番上）に移す
- `ruleset.json`: main の保護
