# VVT Computer Shop (JSP/Servlet - Tomcat 11)

- Java 17 • Jakarta Servlet 6 • JSP 3.1 • JSTL 3.0 (`jakarta.tags.core`)
- MySQL 8 • JNDI DataSource (`jdbc/ShopDB`) • BCrypt
- Giỏ hàng (session), Checkout, Đơn hàng, Đăng ký/Đăng nhập, Admin CRUD

## Chạy
1. Sửa `src/main/webapp/META-INF/context.xml` (user/pass MySQL)
2. Import MySQL: `src/main/resources/schema.sql`
3. Chạy Tomcat 11 từ IDE (NetBeans/IntelliJ) → mở http://localhost:8080/vvt-computer-shop/

## Ghi chú
- Tất cả import là `jakarta.*` để tương thích Tomcat 11
- JSTL dùng URI: `jakarta.tags.core`
