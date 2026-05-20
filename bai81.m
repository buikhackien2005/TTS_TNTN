%=========== bai81.m ==============
n_sym = 50000;               % Số ký tự điều chế
M = [16 64 256];             % Sử dụng 256 thay vì 128 để đảm bảo M-QAM vuông
SNR_db = 0:25;               % Trục SNR từ 0 đến 25 dB

BER = zeros(length(M), length(SNR_db)); 
Pe = zeros(length(M), length(SNR_db));  

% Khởi tạo cửa sổ đồ thị và các thuộc tính vẽ
figure('Name', 'BER cua M-QAM qua AWGN', 'Position', [100, 100, 800, 600]);
hold on;
colors = ['b', 'r', 'k'];     % Màu cho 16, 64, 256
markers = ['o', 's', '^'];    % Ký hiệu cho 16, 64, 256

for k = 1:size(M,2)
    % Tính số bit trên một symbol
    k_bits = log2(M(k)); 
    
    % Chuyển đổi SNR_db sang EbN0 theo dB
    EbN0_db = SNR_db - 10*log10(k_bits);
    
    % Tạo dòng ký tự ngẫu nhiên
    s_stream = randi([0 M(k)-1], 1, n_sym); 
    
    for r = 1:size(SNR_db,2)
        % 1. Điều chế M-QAM (mã hóa Gray)
        s_mod = qammod(s_stream, M(k), 0, 'gray');
        
        % 2. Truyền qua kênh AWGN
        % Hàm awgn nhận trực tiếp SNR
        s_mod_awgn = awgn(s_mod, SNR_db(r), 'measured');
        
        % 3. Giải điều chế M-QAM
        s_demod = qamdemod(s_mod_awgn, M(k), 0, 'gray');
        
        % 4. Tính BER bằng hàm biterr
        % Hàm này trả về số bit lỗi và tỷ lệ lỗi bit (ber_val)
        [~, ber_val] = biterr(s_stream, s_demod);
        BER(k, r) = ber_val;
        
        % 5. Tính xác suất lỗi bit lý thuyết
        Pe(k, r) = berawgn(EbN0_db(r), 'qam', M(k));
    end
    
    % VẼ ĐỒ THỊ BÊN TRONG VÒNG LẶP CHO TỪNG M
    % Lý thuyết: Chỉ vẽ đường (LineStyle = '-'), không dấu
    semilogy(SNR_db, Pe(k, :), 'Color', colors(k), 'LineStyle', '-', 'LineWidth', 1.5);
    
    % Mô phỏng: Chỉ vẽ dấu (Marker), không vẽ đường (LineStyle = 'none')
    semilogy(SNR_db, BER(k, :), 'Color', colors(k), 'Marker', markers(k), 'LineStyle', 'none');
end

% Trang trí đồ thị theo đúng yêu cầu
grid on;
title('Tỷ lệ lỗi bit (BER) của hệ thống M-QAM');
xlabel('SNR (dB)');
ylabel('Xác suất lỗi bit (BER)');
legend('16-QAM (Lý thuyết)', '16-QAM (Mô phỏng)', ...
       '64-QAM (Lý thuyết)', '64-QAM (Mô phỏng)', ...
       '256-QAM (Lý thuyết)', '256-QAM (Mô phỏng)');
%=========== end bai81.m ==============