-- việc dùng  WHERE NOT EXISTS sẽ tối ưu hiệu năng hơn bởi nó chỉ cần check có tồn tại hay không, nếu nó phát hiện chỉ cần 1 cái đủ điều kiện là nó sẽ nhay luôn sang thằng tiếp theo
create database pay_manage;
use pay_manage;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    email VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    payment_date DATE
);

INSERT INTO Students (student_id, email) 
VALUES
(1, 'hoang.vip@gmail.com'),
(2, 'ngudong1@gmail.com'),
(3, 'ngudong2@gmail.com'),
(4, 'active.user@gmail.com');

INSERT INTO Payments (payment_id, student_id, payment_date)
VALUES
(1, 1, '2024-05-20'),
(2, 3, '2023-12-15'),
(3, 4, '2024-01-10');

SELECT *
FROM Students
WHERE NOT EXISTS (
	SELECT 1 
    FROM Payments
    WHERE Payments.student_id = Students.student_id
	AND Payments.payment_date >= '2024-01-01'
    AND Payments.payment_date <= '2024-12-31'
    );