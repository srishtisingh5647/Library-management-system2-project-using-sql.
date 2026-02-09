# Library Management System - Single File Project

class Library:
    def __init__(self):
        self.books = {}

    def add_book(self):
        book_id = input("Enter Book ID: ")
        if book_id in self.books:
            print("Book already exists!")
            return
        title = input("Enter Book Title: ")
        author = input("Enter Author Name: ")
        self.books[book_id] = {
            "title": title,
            "author": author,
            "issued": False
        }
        print("Book added successfully.")

    def view_books(self):
        if not self.books:
            print("No books available.")
            return
        print("\nAvailable Books:")
        print("-" * 40)
        for book_id, details in self.books.items():
            status = "Issued" if details["issued"] else "Available"
            print(f"ID: {book_id}")
            print(f"Title: {details['title']}")
            print(f"Author: {details['author']}")
            print(f"Status: {status}")
            print("-" * 40)

    def issue_book(self):
        book_id = input("Enter Book ID to issue: ")
        if book_id not in self.books:
            print("Book not found.")
            return
        if self.books[book_id]["issued"]:
            print("Book already issued.")
        else:
            self.books[book_id]["issued"] = True
            print("Book issued successfully.")

    def return_book(self):
        book_id = input("Enter Book ID to return: ")
        if book_id not in self.books:
            print("Book not found.")
            return
        if not self.books[book_id]["issued"]:
            print("Book was not issued.")
        else:
            self.books[book_id]["issued"] = False
            print("Book returned successfully.")

    def delete_book(self):
        book_id = input("Enter Book ID to delete: ")
        if book_id in self.books:
            del self.books[book_id]
            print("Book deleted successfully.")
        else:
            print("Book not found.")

def main():
    library = Library()

    while True:
        print("\n=== Library Management System ===")
        print("1. Add Book")
        print("2. View Books")
        print("3. Issue Book")
        print("4. Return Book")
        print("5. Delete Book")
        print("6. Exit")

        choice = input("Enter your choice (1-6): ")

        if choice == "1":
            library.add_book()
        elif choice == "2":
            library.view_books()
        elif choice == "3":
            library.issue_book()
        elif choice == "4":
            library.return_book()
        elif choice == "5":
            library.delete_book()
        elif choice == "6":
            print("Exiting Library Management System.")
            break
        else:
            print("Invalid choice. Try again.")

if __name__ == "__main__":
    main()
