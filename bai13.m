% Khởi tạo các tham số cơ bản
N = 1000;
x_uni = 2*rand(1, N) - 1;        % Tín hiệu phân bố đều từ -1 đến 1
x_sin = sin(linspace(1, 5, N));  % Tín hiệu hình sin có biên độ từ -1 đến 1
nbit = 1:10;                     % Số bit từ 1 đến 10

% Khởi tạo các mảng chứa kết quả
SNqR_uni = zeros(size(nbit));
SNqR_sin = zeros(size(nbit));
SNqR_lt  = 6.02 * nbit;          % Lý thuyết cho phân bố đều

% TÍNH ĐÚNG: Phải tính công suất tín hiệu riêng cho từng loại
Ps_uni = sum(x_uni.^2) / N;
Ps_sin = sum(x_sin.^2) / N;

% Vòng lặp tính toán cho từng trường hợp số bit
for i = 1:length(nbit)
    % 1. Lượng tử hóa bằng hàm lquan (cần file lquan.m ở cùng thư mục)
    [~, xq_uni] = lquan(x_uni, -1, 1, nbit(i));
    [~, xq_sin] = lquan(x_sin, -1, 1, nbit(i));
    
    % 2. Tính sai số lượng tử (Nhiễu lượng tử)
    eq_uni = x_uni - xq_uni;
    eq_sin = x_sin - xq_sin;
    
    % 3. Tính công suất tạp âm lượng tử
    Pq_uni = sum(eq_uni.^2) / N;
    Pq_sin = sum(eq_sin.^2) / N;
    
    % 4. Tính Tỷ số Tín hiệu trên Nhiễu lượng tử (SNqR) theo Decibel (dB)
    SNqR_uni(i) = 10 * log10(Ps_uni / Pq_uni);
    SNqR_sin(i) = 10 * log10(Ps_sin / Pq_sin);
end

% Vẽ đồ thị so sánh
figure;
plot(nbit, SNqR_lt, 'k--', 'LineWidth', 1.5); hold on;
plot(nbit, SNqR_uni, 'b-o', 'LineWidth', 1.5);
plot(nbit, SNqR_sin, 'r-x', 'LineWidth', 1.5);
grid on;
title('Quan hệ giữa SN_qR và số bit lượng tử hóa n');
xlabel('Số bit lượng tử (n)');
ylabel('SN_qR (dB)');
legend('Lý thuyết phân bố đều (6.02n)', 'Mô phỏng (Phân bố đều)', 'Mô phỏng (Hình sin)', 'Location', 'northwest');