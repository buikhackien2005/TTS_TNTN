% Khởi tạo dữ liệu
len = 100000;          % Số lượng mẫu
x_rand = randn(1, len); % Hàm randn sinh ra số ngẫu nhiên phân phối chuẩn

% Khởi tạo các khoảng bin cho histogram
step = 0.1;
k = -5:step:5;

% Tính toán mô phỏng (Dùng hist theo sách)
px_mophong = hist(x_rand, k) / len / step;

% Tính toán lại đường lý thuyết để so sánh
Px_lythuyet = exp(-k.^2 / 2) / sqrt(2*pi);

% Vẽ đồ thị chồng chập
figure(2);
stem(k, px_mophong, 'r'); % Vẽ đồ thị rời rạc màu đỏ cho mô phỏng
hold on;
plot(k, Px_lythuyet, 'b', 'LineWidth', 2); % Vẽ đường lý thuyết màu xanh
hold off;

% Trang trí đồ thị
title('So sanh Phan bo Gauss Mo phong vs Ly thuyet');
xlabel('Giá trị x');
ylabel('Mật độ P(x)');
legend('Mo phong', 'Ly thuyet');
grid on;