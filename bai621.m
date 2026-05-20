% Dải giá trị của x
x = -5:0.1:5;

% Hàm mật độ xác suất phân phối chuẩn hóa (mu = 0, sigma = 1)
Px = exp(-x.^2 / 2) / sqrt(2*pi);

% Vẽ đồ thị
figure(1);
plot(x, Px, 'b', 'LineWidth', 1.5);
title('Ham mat do xac suat cua phan phoi chuan hoa (Ly thuyet)');
xlabel('x');
ylabel('P(x)');
grid on;