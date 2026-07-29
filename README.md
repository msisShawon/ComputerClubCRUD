# 🖥️ Computer Club — Membership Management System

A lightweight Spring Boot web application for managing computer club memberships — register members, track their status, and handle renewals, all from a clean Thymeleaf-based console.

Built with **Spring Boot**, **Spring Data JPA**, **MySQL**, **Thymeleaf**, and **Lombok**, following a clean interface-driven service layer.

---

## ✨ Features

- ✅ Full CRUD for club members (Create, Read, Update, Delete)
- ✅ Server-side validation with `@Valid` + `BindingResult`
- ✅ Membership status tracking via enum (`ACTIVE`, `INACTIVE`, `SUSPENDED`, `EXPIRED`)
- ✅ Interface-driven service layer (`MemberInterface` → `MemberService`)
- ✅ SweetAlert2 confirmation dialog before deleting a member
- ✅ Flash success messages on save/delete
- ✅ Clean, dark "console" themed UI — no Bootstrap boilerplate
- ✅ MySQL persistence with auto schema creation (`ddl-auto=update`)

---

## 🛠️ Tech Stack

| Layer          | Technology                          |
|----------------|--------------------------------------|
| Language       | Java 21                              |
| Framework      | Spring Boot 4.1                      |
| Persistence    | Spring Data JPA / Hibernate          |
| Database       | MySQL                                |
| Templating     | Thymeleaf                            |
| Validation     | Jakarta Bean Validation              |
| Boilerplate    | Lombok                               |
| Delete Confirm | SweetAlert2 (CDN)                    |
| Build Tool     | Maven (Maven Wrapper included)       |

---

## 📁 Project Structure

```
ComputerClub/
├── pom.xml
├── mvnw / mvnw.cmd
└── src/main/
    ├── java/com/computerclub/
    │   ├── ComputerClubApplication.java   # Main entry point + root redirect
    │   ├── Member.java                    # JPA entity
    │   ├── MembershipStatus.java          # Enum: ACTIVE, INACTIVE, SUSPENDED, EXPIRED
    │   ├── MemberRepository.java          # Spring Data JPA repository
    │   ├── MemberInterface.java           # Service contract
    │   ├── MemberService.java             # Service implementation
    │   └── MemberController.java          # MVC controller (list/new/edit/save/delete)
    └── resources/
        ├── application.properties
        ├── static/css/style.css
        └── templates/
            ├── member-list.html
            └── member-form.html
```

---

## 🧭 Routes Reference

| Method | Path                    | Description                     |
|--------|-------------------------|----------------------------------|
| GET    | `/members`              | List all members                |
| GET    | `/members/new`          | Show blank member form           |
| GET    | `/members/edit/{id}`    | Show form pre-filled for editing |
| POST   | `/members/save`         | Create or update a member        |
| GET    | `/members/delete/{id}`  | Delete a member                  |

---

## 🗄️ Member Fields

| Field              | Type          | Notes                                   |
|--------------------|---------------|-------------------------------------------|
| `id`               | Long          | Auto-generated primary key                |
| `fullName`         | String        | Required                                  |
| `email`            | String        | Required, must be a valid email, unique   |
| `phone`            | String        | Required                                  |
| `address`          | String        | Optional                                  |
| `joinDate`         | LocalDate     | Required                                  |
| `membershipStatus` | Enum          | `ACTIVE`, `INACTIVE`, `SUSPENDED`, `EXPIRED` |
| `monthlyFee`       | BigDecimal    | Required, must be greater than zero       |

---

## 📄 License

This project is provided as-is for internal/educational use. Add your preferred license here.

---

## ⭐ Support

If this project helped you understand SOLID principles, consider giving it a ⭐ on GitHub.
It motivates future improvements and helps others discover the project.

---

## 👨‍💻 Author

**Md Shiful Islam Shawon**
Java • Spring Boot • Backend Development • AI/ML Enthusiast

> "First make it work, then make it right, then make it clean."
