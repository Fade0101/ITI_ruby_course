require 'json'

puts "Loading the Book Inventory Application"

file_path = 'books.json'
json_data = File.read(file_path)
books = JSON.parse(json_data)["books"]

def list_books(books)
  books.each do |book|
    puts "ISBN: #{book['Isbn']}"
    puts "Title: #{book['title']}"
    puts "Author: #{book['author']}"
    puts "Count: #{book['count'] || 1}"
    puts "-----------------------------"
  end
end

def sort_by_isbn(books)
  books.sort_by { |book| book['Isbn'].to_i }
end

def add_book(books, isbn, title, author)
  existing_book = books.find { |book| book['Isbn'] == isbn }
  if existing_book
    existing_book['count'] ||= 1
    existing_book['count'] += 1
    existing_book['title'] = title
    existing_book['author'] = author
    puts "Book already exists count updated to #{existing_book['count']}."
  else
    books << {
      "Isbn" => isbn,
      "title" => title,
      "author" => author,
      "count" => 1
    }
    puts "Book added successfully."
  end
end
def remove_book_by_isbn(books, isbn)
  removed_book = books.find { |book| book['Isbn'] == isbn }
  if removed_book
    books.delete(removed_book)
    puts "Book removed "
  else
    puts "Book not found."
  end
end

def search_book_by_isbn(books, isbn)
  books.find { |book| book['Isbn'] == isbn }
end

def search_book_by_title(books, title)
  books.find { |book| book['title'].downcase == title.downcase }
end

def search_book_by_author(books, author)
  books.find { |book| book['author'].downcase == author.downcase }
end

loop do
  puts
  puts "Welcome to the Book Inventory"
  puts "-----------------------------"
  puts "Choose an option or 0 to exit:"
  puts "1. List all books"
  puts "2. Add a new book"
  puts "3. Remove a book by ISBN"
  puts "4. Search for a book by ISBN"
  puts "5. Search for a book by Title"
  puts "6. Search for a book by Author"

  option = gets.chomp.to_i

  case option
  when 1
    sorted_books = sort_by_isbn(books)
    list_books(sorted_books)
  when 2
    puts "Enter ISBN:"
    isbn = gets.chomp.strip
    puts "Enter Title:"
    title = gets.chomp.strip
    puts "Enter Author:"
    author = gets.chomp.strip
    if isbn.empty? || title.empty? || author.empty?
      puts "Input cannot be empty."
      next
    end
    add_book(books, isbn, title, author)
  when 3
    puts "Enter ISBN of the book to remove:"
    isbn = gets.chomp.strip
    if isbn.empty?
      puts "ISBN cannot be empty."
      next
    end
    remove_book_by_isbn(books, isbn)
  when 4
    puts "Enter ISBN of the book to search:"
    isbn = gets.chomp.strip
    book = search_book_by_isbn(books, isbn)
    if book
      puts "Book found:"
      puts "ISBN: #{book['Isbn']}"
      puts "Title: #{book['title']}"
      puts "Author: #{book['author']}"
      puts "Count: #{book['count'] }"
    else
      puts "Book not found."
    end

  when 5
    puts "Enter title of the book to search:"
    title = gets.chomp.strip

    book = search_book_by_title(books, title)

    if book
      puts "Book found:"
      puts "ISBN: #{book['Isbn']}"
      puts "Title: #{book['title']}"
      puts "Author: #{book['author']}"
      puts "Count: #{book['count'] || 1}"
    else
      puts "Book not found."
    end

  when 6
    puts "Enter author of the book to search:"
    author = gets.chomp.strip

    book = search_book_by_author(books, author)

    if book
      puts "Book found:"
      puts "ISBN: #{book['Isbn']}"
      puts "Title: #{book['title']}"
      puts "Author: #{book['author']}"
      puts "Count: #{book['count'] || 1}"
    else
      puts "Book not found."
    end

  when 0
    puts "Exiting the program. Goodbye!"
    break

  else
    puts "Invalid option. Please try again."
  end
end