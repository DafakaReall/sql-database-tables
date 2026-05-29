-- 1) ТАБЛИЦІ GROUPS ТА STUDENTS
CREATE TABLE Groups (
    group_id INT IDENTITY(1,1) PRIMARY KEY,
    group_name VARCHAR(50) NOT NULL
);

CREATE TABLE Students (
    student_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    age INT NOT NULL,
    group_code INT,
    CONSTRAINT CHK_StudentAge CHECK (age >= 16),
    CONSTRAINT FK_StudentGroup FOREIGN KEY (group_code) REFERENCES Groups(group_id)
);

-- 2) ТАБЛИЦІ AUTHORS ТА BOOKS
CREATE TABLE Authors (
    author_id INT IDENTITY(1,1) PRIMARY KEY,
    author_name NVARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    book_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    pages_count INT NOT NULL,
    author_id INT NOT NULL,
    CONSTRAINT CHK_BookPages CHECK (pages_count > 0),
    CONSTRAINT FK_BookAuthor FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 3) ТАБЛИЦІ TEACHERS ТА COURSES
CREATE TABLE Teachers (
    teacher_id INT IDENTITY(1,1) PRIMARY KEY,
    teacher_name NVARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    course_name NVARCHAR(150) NOT NULL,
    hours INT NOT NULL,
    teacher_id INT,
    CONSTRAINT CHK_CourseHours CHECK (hours >= 0),
    CONSTRAINT FK_CourseTeacher FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

-- 4) ТАБЛИЦІ CUSTOMERS ТА ORDERS
CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT GETDATE(),
    amount DECIMAL(10, 2) NOT NULL,
    customer_id INT NOT NULL,
    CONSTRAINT CHK_OrderAmount CHECK (amount > 0),
    CONSTRAINT FK_OrderCustomer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 5) ТАБЛИЦІ CATEGORIES ТА PRODUCTS
CREATE TABLE Categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT,
    CONSTRAINT CHK_ProductPrice CHECK (price >= 0),
    CONSTRAINT FK_ProductCategory FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);