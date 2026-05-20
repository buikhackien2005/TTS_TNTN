% --- BÀI 7.2: ĐÁNH GIÁ XÁC SUẤT LỖI BIT QPSK ---

N_bits = 1000000;        % Tăng số bit để mô phỏng chính xác ở SNR cao
N_sym = N_bits / 2;

% Sinh bit và điều chế QPSK
data_I = randi([0 1], 1, N_sym);
data_Q = randi([0 1], 1, N_sym);
I = 1 - 2*data_I;
Q = 1 - 2*data_Q;
s = (I + 1i*Q) / sqrt(2);

% Các mức SNR theo yêu cầu
SNR_dB = [0, 2, 4, 6, 8];
SNR_linear = 10.^(SNR_dB / 10); % Đổi từ dB sang hệ số tuyến tính

% Khởi tạo mảng lưu kết quả
BER_sim = zeros(1, length(SNR_dB));
BER_lythuyet = zeros(1, length(SNR_dB));

for k = 1:length(SNR_dB)
    % 1. Truyền qua kênh AWGN
    r = awgn(s, SNR_dB(k), 'measured');
    
    % 2. Giải điều chế (Quyết định dựa trên mặt phẳng tọa độ)
    % Nếu phần thực > 0 -> I_rx = 0; Nếu < 0 -> I_rx = 1
    rx_I = real(r) < 0; 
    rx_Q = imag(r) < 0;
    
    % 3. Đếm số bit lỗi
    err_I = sum(rx_I ~= data_I);
    err_Q = sum(rx_Q ~= data_Q);
    total_err = err_I + err_Q;
    
    % Tính BER mô phỏng
    BER_sim(k) = total_err / N_bits;
    
    % Tính BER lý thuyết theo công thức 7.3
    % Chú ý: Es/N0 = SNR. Vì 1 symbol có 2 bit -> Eb/N0 = SNR/2
    BER_lythuyet(k) = 0.5 * erfc(sqrt(SNR_linear(k) / 2));
end

% 4. In kết quả ra Command Window để điền vào bảng
disp('--- Bảng kết quả BER ---');
disp(['SNR (dB)       : ', num2str(SNR_dB)]);
disp(['BER Lý thuyết  : ', num2str(BER_lythuyet)]);
disp(['BER Mô phỏng   : ', num2str(BER_sim)]);

% 5. Vẽ đồ thị so sánh (Sử dụng hàm semilogy cho trục Y logarit)
figure('Name', 'So sanh BER QPSK');
% Lý thuyết: đường liền không ký hiệu
semilogy(SNR_dB, BER_lythuyet, 'k-', 'LineWidth', 1.5); 
hold on;
% Mô phỏng: ký hiệu không đường kẻ
semilogy(SNR_dB, BER_sim, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5); 

title('Xác suất lỗi bit (BER) của kỹ thuật điều chế QPSK');
xlabel('SNR (dB)');
ylabel('Tỷ lệ lỗi bit (BER)');
legend('Lý thuyết', 'Mô phỏng');
grid on;