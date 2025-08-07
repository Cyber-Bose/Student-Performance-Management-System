# 🎓 Student Performance Management System

A simple and beginner-friendly SQL project to manage and analyze student academic performance. It demonstrates how to design tables, insert sample data, and perform useful analytical queries.

---

## 📌 Features

- ✅ Student & Subject Management
- 📥 Marks entry system
- 📊 Useful performance queries
- ❌ Identify failing students
- 🏆 Find toppers per subject
- 📈 Analyze class-wise and subject-wise averages

---

## 🛠️ Technologies Used

- **SQL** (MySQL/PostgreSQL compatible)
- Relational Database Design

---

## 🗂️ Tables Structure

1. **Students**
   - `student_id` (INT, PK)
   - `name` (VARCHAR)
   - `age` (INT)
   - `gender` (VARCHAR)
   - `class` (VARCHAR)

2. **Subjects**
   - `subject_id` (INT, PK)
   - `name` (VARCHAR)

3. **Marks**
   - `mark_id` (INT, PK)
   - `student_id` (FK)
   - `subject_id` (FK)
   - `marks` (INT)

---

## 🧪 Sample Data

Includes 5 students, 3 subjects, and 15 marks entries to simulate a real environment.

