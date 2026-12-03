echo "Running build script"

mkdir -p ./web

# build js code
bun run webpack --mode=production ./src/index.mjs --output-path ./web  

# embed js into html
jscode="./web/main.js"
htmlcode="./page.html"
keyword="//SCRIPTINSERTKEYWORD"
echo JS Code: ${jscode}, htmlcode: ${htmlcode}, keyword: $keyword

# use awk to combine two files to make index.html
awk -v kw="$keyword" '
NR == FNR {
    js = (NR == 1 ? $0 : js ORS $0)
    next
  }
  index($0, kw) > 0 {
    print js
    next
  }
  { print }
' "$jscode" "$htmlcode" > ./web/index.html

# cleanup temporary files
rm ./web/main.js

# move favicon
cp ./favicon.ico ./web/favicon.ico
