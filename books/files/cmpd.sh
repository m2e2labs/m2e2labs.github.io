cd ~/Documents/Paper_Engine_Studio
c(){ echo "=== $2 vs live $1"; diff -rq paper-engine-2/books/$1 writer-practice/books/$2 | grep -vE "dist|\.previous|\.epub|shots" | sed "s#writer-practice/books/##;s#paper-engine-2/books/##" | head -20
python3 - "paper-engine-2/books/$1/book.html" "writer-practice/books/$2/book.html" <<'P'
import sys,re,difflib
a,b=[open(p,encoding='utf8').read().replace('\r','') for p in sys.argv[1:]]
A,B=a.split('\n'),b.split('\n')
for l in difflib.unified_diff(A,B,lineterm='',n=0):
    if l[:3] in('---','+++'): continue
    print(l[:700])
P
}
c power-bi-beginner power-bi-beginner-draft-6 ; c power-query power-query-draft-4 
