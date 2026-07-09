# 🍽️ JSP Restaurant Menu Project

A dynamic **Restaurant Menu Management System** built using **Java, JSP, JDBC, PostgreSQL, HTML, CSS, and JavaScript**. This project allows restaurants to display menu items with different categories and sizes (Full, Half, Quarter) in a clean and responsive interface.

---

## 📌 Features

- 🍴 Dynamic Restaurant Menu
- 🥗 Category-wise Menu Display
- 💰 Multiple Price Options
  - Full
  - Half
  - Quarter
- 🗄️ PostgreSQL Database Integration
- 🔍 Fetch Menu Data Dynamically using JDBC
- 🎨 Responsive and User-Friendly UI
- 📱 Mobile Friendly Design
- ⚡ Fast Data Loading
- 🧹 Clean Code Structure
- 📂 Easy to Extend

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| Java | Backend Logic |
| JSP | Dynamic Web Pages |
| JDBC | Database Connectivity |
| PostgreSQL | Database |
| HTML5 | Structure |
| CSS3 | Styling |
| JavaScript | Client-side Functionality |
| Eclipse IDE | Development |
| Apache Tomcat | Web Server |
| Git & GitHub | Version Control |

---

## 🗃️ Database Structure

The project uses the following tables:

### 📁 Category

Stores food categories.

| Column |
|--------|
| cg_id |
| cg_name |

---

### 📁 Menu Table

Stores menu item information.

| Column |
|--------|
| m_id |
| m_name |
| cg_id |

---

### 📁 Size

Stores available serving sizes.

| Column |
|--------|
| s_id |
| size |

Example:

- Full
- Half
- Quarter

---

### 📁 Menu Price

Stores prices according to menu item and size.

| Column |
|--------|
| mp_id |
| m_id |
| s_id |
| price |

---

## 📸 Screenshots

### Home Page

```
(Add Screenshot Here)
```

Example:

```
screenshots/home.png
```

---

### Restaurant Menu

```
(Add Screenshot Here)
```

Example:

```
screenshots/menu.png
```

---

### Database Tables

```
(Add Screenshot Here)
```

Example:

```
screenshots/database.png
```

---

## 🚀 Installation

### Clone Repository

```bash
git clone https://github.com/nishantpay/JspRestroMenu.git
```

---

### Import Project

- Open Eclipse
- Import Existing Dynamic Web Project
- Select Project Folder

---

### Configure Database

Create PostgreSQL Database.

Example:

```sql
CREATE DATABASE restaurant_menu;
```

Update database credentials inside your JDBC connection.

```java
String url="jdbc:postgresql://localhost:5432/restaurant_menu";
String user="postgres";
String password="your_password";
```

---

### Run Project

- Start Apache Tomcat Server
- Run Project
- Open Browser

```
http://localhost:8080/WEBNISHANT/
```

---

## 📂 Project Structure

```
WEBNISHANT
│
├── src/
│
├── WebContent/
│
├── META-INF/
│
├── WEB-INF/
│
├── index.jsp
│
├── menu.jsp
│
├── css/
│
├── images/
│
└── database/
```

---

## 🎯 Future Improvements

- ✅ Admin Dashboard
- ✅ QR Code Menu
- ✅ Online Ordering
- ✅ Food Images
- ✅ Search Menu
- ✅ Filter by Category
- ✅ Customer Reviews
- ✅ Offers & Discounts
- ✅ Payment Integration
- ✅ Dark Mode

---

## 👨‍💻 Developer

**Nishant Patel**

📍 Madhya Pradesh, India

💻 Java Full Stack Developer

🌐 GitHub

https://github.com/nishantpay

---

## ⭐ Support

If you like this project, don't forget to give it a ⭐ on GitHub.

---

## 📜 License

This project is developed for educational and learning purposes.

© 2026 Nishant Patel. All Rights Reserved.
