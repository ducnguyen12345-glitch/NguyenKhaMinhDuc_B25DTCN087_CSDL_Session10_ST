use ss10;

CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

INSERT INTO Records_North 
VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');

INSERT INTO Records_South 
VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

CREATE VIEW National_Record_View AS
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;

SELECT * FROM National_Record_View;

-- KHÔNG mất dữ liệu
-- Vì dùng UNION ALL
-- => Giữ nguyên tất cả bản ghi (kể cả trùng ID)

-- So sánh UNION & UNION ALL
-- UNION: Loại bỏ dòng giống nhau, Chậm hơn
-- UNION ALL: Không loại trùng, Nhanh hơn

/*
	UNION ALL giúp gộp dữ liệu từ nhiều bảng mà không cần tạo bảng mới, tiết kiệm dung lượng. 
    Đồng thời, việc thêm cột ảo Branch_Name giúp phân biệt dữ liệu từ các chi nhánh.
*/