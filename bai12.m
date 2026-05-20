% Tạo biến t
t = 0:0.01:20;

% Tạo tín hiệu xt ngẫu nhiên
xt = sin(randn(1)*t) + cos(rand(1)*t); 

% Chọn số bit n ngẫu nhiên (từ 2 đến 4 bit) và gán vào biến n_bit để dễ theo dõi
n_bit = randi(3) + 1; 

% Lượng tử hóa
[inx, xqt] = lquan(xt, -1, 1, n_bit);

% Vẽ đồ thị 2 tín hiệu trên cùng 1 hình
plot(t, xt, 'b', t, xqt, 'r');
grid on;

% Điền các thông tin vào đồ thị
title('Đồ thị tín hiệu xt và xqt');
xlabel('Thời gian t');
ylabel('Biên độ');
legend('Tín hiệu gốc (xt)', 'Tín hiệu lượng tử hóa (xqt)');

% In số bit ra Command Window để trả lời câu hỏi 1.1
disp(['Số bit n đã dùng là: ', num2str(n_bit)]);