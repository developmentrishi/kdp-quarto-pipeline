#!/bin/bash
set -e # Stop immediately if any build fails

# Define your project output filename here (must match line 8 of _quarto.yml)
BOOK_NAME="Book-Title-Goes-Here"

# Clean previous build caches and completely empty the final directory
echo "🧹 Purging old builds and cleaning _final_book/ directory..."
rm -rf .quarto _book _final_book
mkdir -p _final_book

echo "📘 Book 1/3: Compiling Paperback PDF..."
quarto render --to pdf-paperback
mv "_book/${BOOK_NAME}.pdf" "_final_book/${BOOK_NAME}-Paperback.pdf"

echo "📕 Book 2/3: Compiling Hardcover PDF..."
quarto render --to pdf-hardcover
mv "_book/${BOOK_NAME}.pdf" "_final_book/${BOOK_NAME}-Hardcover.pdf"

echo "📗 Book 3/3: Compiling Ebook EPUB..."
quarto render --to epub
mv "_book/${BOOK_NAME}.epub" "_final_book/${BOOK_NAME}-Ebook.epub"

echo "✨ All three KDP editions successfully generated in the _final_book/ directory!"