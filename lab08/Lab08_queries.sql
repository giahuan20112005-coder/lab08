-- Q1: Liệt kê danh sách sách: book_id, title, category_name, publisher_name, price, stock
SELECT b.book_id, b.title, c.category_name, p.publisher_name, b.price, b.stock
FROM books b
JOIN categories c ON b.category_id = c.category_id
JOIN publishers p ON b.publisher_id = p.publisher_id;

-- Q2: Thống kê số sách theo từng danh mục (hiển thị cả danh mục chưa có sách)
SELECT c.category_name, COUNT(b.book_id) as total_books
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;

-- Q3: Danh sách phiếu mượn (loans): loan_id, member_name, loan_date, due_date, status
SELECT l.loan_id, m.full_name, l.loan_date, l.due_date, l.status
FROM loans l
JOIN members m ON l.member_id = m.member_id;

-- Q4: Danh sách các sách đang được mượn (status = 'BORROWED')
SELECT m.full_name, b.title, li.qty, l.due_date
FROM members m
JOIN loans l ON m.member_id = l.member_id
JOIN loan_items li ON l.loan_id = li.loan_id
JOIN books b ON li.book_id = b.book_id
WHERE l.status = 'BORROWED';

-- Q5: Top 5 sách được mượn nhiều nhất
SELECT b.title, SUM(li.qty) as total_borrowed
FROM books b
JOIN loan_items li ON b.book_id = li.book_id
GROUP BY b.book_id
ORDER BY total_borrowed DESC
LIMIT 5;

-- Q6: Thống kê số lần mượn theo từng thành viên
SELECT m.full_name, COUNT(DISTINCT l.loan_id) as total_loans
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id;

-- Q7: Tìm các sách chưa từng được mượn
SELECT b.title
FROM books b
LEFT JOIN loan_items li ON b.book_id = li.book_id
WHERE li.book_id IS NULL;

-- Q8: Danh sách các phiếu mượn quá hạn
SELECT l.loan_id, m.full_name, l.due_date, DATEDIFF(CURDATE(), l.due_date) as days_overdue
FROM loans l
JOIN members m ON l.member_id = m.member_id
WHERE l.status = 'BORROWED' AND l.due_date < CURDATE();

-- Q9: Tổng số lượng sách mượn theo từng danh mục (chỉ lấy danh mục có tổng qty >= 5)
SELECT c.category_name, SUM(li.qty) as total_qty
FROM categories c
JOIN books b ON c.category_id = b.category_id
JOIN loan_items li ON b.book_id = li.book_id
GROUP BY c.category_id
HAVING total_qty >= 5;

-- Q10: Bạn đọc tích cực: mượn >= 3 phiếu trong 30 ngày gần nhất
SELECT m.full_name, COUNT(l.loan_id) as loan_count
FROM members m
JOIN loans l ON m.member_id = l.member_id
WHERE l.loan_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY m.member_id
HAVING loan_count >= 3;