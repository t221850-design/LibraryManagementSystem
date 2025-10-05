import java.util.*;

public class LibraryManagementSystem {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        ArrayList<Book> books = new ArrayList<>();

        Admin admin = new Admin("Admin", "admin", "admin123", books);
        Member member = new Member("Anusha", "anusha", "1234", books);

        DatabaseConnection.connect();

        while (true) {
            System.out.println("\n=== Library Management System ===");
            System.out.println("1. Admin Login");
            System.out.println("2. Member Login");
            System.out.println("3. Exit");
            System.out.print("Enter your choice: ");
            int choice = sc.nextInt();
            sc.nextLine();

            if (choice == 1) {
                System.out.print("Enter username: ");
                String u = sc.nextLine();
                System.out.print("Enter password: ");
                String p = sc.nextLine();
                if (u.equals(admin.getUsername()) && p.equals(admin.getPassword())) {
                    admin.menu();
                } else {
                    System.out.println("Invalid admin credentials!");
                }
            } else if (choice == 2) {
                System.out.print("Enter username: ");
                String u = sc.nextLine();
                System.out.print("Enter password: ");
                String p = sc.nextLine();
                if (u.equals(member.getUsername()) && p.equals(member.getPassword())) {
                    member.menu();
                } else {
                    System.out.println("Invalid member credentials!");
                }
            } else if (choice == 3) {
                System.out.println("Exiting system...");
                break;
            } else {
                System.out.println("Invalid choice!");
            }
        }
    }
}
