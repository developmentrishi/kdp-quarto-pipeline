@echo off
:: Enable UTF-8 encoding so emojis display properly in Windows Terminal
chcp 65001 >nul

:: Define your project output filename here (must match line 8 of _quarto.yml)
set "BOOK_NAME=Book-Title-Goes-Here"

:: Clean previous build caches and completely empty the final directory
echo 🧹 Purging old builds and cleaning _final_book/ directory...
if exist .quarto rmdir /s /q .quarto
if exist _book rmdir /s /q _book
if exist _final_book rmdir /s /q _final_book
mkdir _final_book

echo 📘 Book 1/3: Compiling Paperback PDF...
quarto render --to pdf-paperback
if %errorlevel% neq 0 (
    echo ❌ Paperback build failed! Exiting...
    exit /b %errorlevel%
)
move /Y "_book\%BOOK_NAME%.pdf" "_final_book\%BOOK_NAME%-Paperback.pdf" >nul

echo 📕 Book 2/3: Compiling Hardcover PDF...
quarto render --to pdf-hardcover
if %errorlevel% neq 0 (
    echo ❌ Hardcover build failed! Exiting...
    exit /b %errorlevel%
)
move /Y "_book\%BOOK_NAME%.pdf" "_final_book\%BOOK_NAME%-Hardcover.pdf" >nul

echo 📗 Book 3/3: Compiling Ebook EPUB...
quarto render --to epub
if %errorlevel% neq 0 (
    echo ❌ Ebook build failed! Exiting...
    exit /b %errorlevel%
)
move /Y "_book\%BOOK_NAME%.epub" "_final_book\%BOOK_NAME%-Ebook.epub" >nul

echo ✨ All three KDP editions successfully generated in the _final_book/ directory!