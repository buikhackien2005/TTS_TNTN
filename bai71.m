% --- BÀI 7.1: MÔ PHỎNG CHÒM SAO QPSK ---

N_bits = 50000;          % Số lượng bit
N_sym = N_bits / 2;      % Số lượng ký tự (symbol), mỗi symbol 2 bit

% 1. Sinh bit ngẫu nhiên cho 2 luồng I và Q (Đồng pha và Vuông pha)
data_I = randi([0 1], 1, N_sym);
data_Q = randi([0 1], 1, N_sym);

% 2. Điều chế QPSK (Sử dụng mã Gray: 0 -> 1, 1 -> -1)
I = 1 - 2*data_I; 
Q = 1 - 2*data_Q;

% Tạo tín hiệu phức và chuẩn hóa năng lượng ký tự Es = 1
s = (I + 1i*Q) / sqrt(2); 

% 3. Mảng SNR cần khảo sát
SNR_dB = [6, 3, 0];

% Vẽ đồ thị
figure('Name', 'Bieu do chom sao QPSK', 'Position', [100, 100, 1200, 400]);

for k = 1:length(SNR_dB)
    % Thêm nhiễu AWGN
    r = awgn(s, SNR_dB(k), 'measured');
    
    subplot(1, 3, k);
    % Vẽ tín hiệu có nhiễu (dấu chấm xanh)
    plot(real(r), imag(r), 'b.', 'MarkerSize', 5);
    hold on;
    % Vẽ tín hiệu QPSK lý thuyết không nhiễu (ngôi sao đỏ)
    plot(real(s), imag(s), 'r*', 'MarkerSize', 10, 'LineWidth', 2);
    
    % Trang trí đồ thị
    title(['SNR = ', num2str(SNR_dB(k)), ' dB']);
    xlabel('Thành phần đồng pha (I)');
    ylabel('Thành phần vuông pha (Q)');
    axis([-2 2 -2 2]); % Cố định khung trục tọa độ
    grid on;
    xline(0, 'k--'); yline(0, 'k--'); % Vẽ trục tọa độ
end