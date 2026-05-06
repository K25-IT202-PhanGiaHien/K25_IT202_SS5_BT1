CREATE DATABASE ss05;
USE ss05;

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
  AND rating > 4.0;
  
/*
Nguyên nhân lỗi nằm ở quy tắc ưu tiên toán tử trong SQL:
AND được ưu tiên thực thi trước OR.

Đoạn code:
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1'
   OR district = 'Quận 3'
   AND rating > 4.0;

được SQL hiểu là:
district = 'Quận 1'
OR (district = 'Quận 3' AND rating > 4.0)

Vì vậy:
Mọi nhà hàng ở Quận 1 đều được lấy ra dù rating thấp.
Chỉ các quán ở Quận 3 mới bị kiểm tra điều kiện rating > 4.0.

Đó là lý do xuất hiện các quán Quận 1 rating 2–3 sao trong danh sách.
*/