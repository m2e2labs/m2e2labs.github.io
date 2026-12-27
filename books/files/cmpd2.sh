cd ~/Documents/Paper_Engine_Studio
diff <(tr -d '\r' < paper-engine-2/books/power-bi-dax/book.html) <(tr -d '\r' < writer-practice/books/power-bi-dax-draft-8/book.html) | cut -c1-600
ls -d writer-practice/books/power-bi*; ls -la writer-practice/books/power-bi-dax-draft-8 | head -30
