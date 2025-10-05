import java.util.*;

public class Member extends User {
    private ArrayList<Book> books;

    public Member(String name, String username, String password, ArrayList<Book> books) {
        super(name, username, password);
        this.books = books;
    }

    @Override
    public void menu() {
        Scanner sc = new Scanner(System.in);
        while (true) {
            System.out.println("\n=== Member Menu ===");
            System.out.println("1. View Available Books");
            System.out.println("2. Logout");
            System.out.print("Enter your choice: ");
            int choice = sc.nextInt();
            if (choice == 1) viewAvailableBooks();
            else if (choice == 2) break;
            else System.out.println("Invalid choice!");
        }
    }

    private void viewAvailableBooks() {
        System.out.println("\n--- Available Books ---");
        for (Book book : books)
            if (book.isAvailable())
                book.displayBook();
    }
}
