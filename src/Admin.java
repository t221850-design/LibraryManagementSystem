import java.util.*;

public class Admin extends User {
    private ArrayList<Book> books;

    public Admin(String name, String username, String password, ArrayList<Book> books) {
        super(name, username, password);
        this.books = books;
    }

    @Override
    public void menu() {
        Scanner sc = new Scanner(System.in);
        while (true) {
            System.out.println("\n=== Admin Menu ===");
            System.out.println("1. Add Book");
            System.out.println("2. View Books");
            System.out.println("3. Logout");
            System.out.print("Enter your choice: ");
            int choice = sc.nextInt();
            sc.nextLine();

            if (choice == 1) addBook(sc);
            else if (choice == 2) viewBooks();
            else if (choice == 3) break;
            else System.out.println("Invalid choice!");
        }
    }

    private void addBook(Scanner sc) {
        System.out.print("Enter Book ID: ");
        int id = sc.nextInt();
        sc.nextLine();
        System.out.print("Enter Title: ");
        String title = sc.nextLine();
        System.out.print("Enter Author: ");
        String author = sc.nextLine();
        System.out.print("Enter ISBN: ");
        String isbn = sc.nextLine();
        books.add(new Book(id, title, author, isbn, true));
        System.out.println("Book added successfully!");
    }

    private void viewBooks() {
        System.out.println("\n--- Book List ---");
        for (Book book : books) book.displayBook();
    }
}
