# HƯỚNG DẪN CÀI ĐẶT WINDOWS VM VÀ SQL SERVER 2019

## 📋 TÓM TẮT TÌNH TRẠNG HỆ THỐNG

### ✅ Đã có sẵn:
- **QEMU/KVM**: Công cụ ảo hóa chính trên Linux
- **virt-manager**: Giao diện đồ họa để quản lý VM
- **Dung lượng đĩa**: 42GB còn trống (đủ cho Windows VM)

### ⚠️ Cần làm:
- **Thêm user vào group libvirt và kvm** để có quyền tạo VM
- **Download Windows ISO** 
- **Tạo và cài đặt VM**

---

## 🔧 BƯỚC 1: CẤP QUYỀN CHO USER

Chạy lệnh sau để thêm user vào group cần thiết:

```bash
sudo usermod -aG libvirt,kvm $USER
```

**Sau đó LOGOUT và LOGIN lại** (hoặc khởi động lại máy) để quyền có hiệu lực.

Kiểm tra lại:
```bash
groups
# Phải thấy "libvirt" và "kvm" trong danh sách
```

---

## 💿 BƯỚC 2: DOWNLOAD WINDOWS ISO

### Tùy chọn 1: Windows 10 (Khuyến nghị cho người dùng thông thường)
- Link: https://www.microsoft.com/en-us/software-download/windows10
- Kích thước: ~5.5GB
- Yêu cầu: RAM tối thiểu 4GB cho VM

### Tùy chọn 2: Windows 11
- Link: https://www.microsoft.com/en-us/software-download/windows11
- Kích thước: ~6GB
- Yêu cầu: TPM 2.0 (có thể bypass khi cài trong VM)

### Tùy chọn 3: Windows Server 2019 (Tốt nhất cho SQL Server)
- Link: https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2019
- Phiên bản Evaluation 180 ngày miễn phí
- Kích thước: ~5.3GB
- **Được Microsoft khuyến nghị** để chạy SQL Server sản xuất

**Lưu file ISO vào**: `/home/tien/Virtual_Machine/ISO/`

---

## 🖥️ BƯỚC 3: TẠO VIRTUAL MACHINE

### 3.1. Mở virt-manager:
```bash
virt-manager
```

### 3.2. Tạo VM mới:
1. Click nút **"Create a new virtual machine"** (biểu tượng máy tính với dấu +)
2. Chọn **"Local install media (ISO image or CDROM)"**
3. Click **"Forward"**

### 3.3. Chọn ISO:
1. Click **"Browse..."**
2. Click **"Browse Local"** 
3. Tìm và chọn file Windows ISO đã tải
4. Bỏ tick **"Automatically detect from the installation media"** nếu không nhận diện được
5. Tìm và chọn **"Microsoft Windows 10"** hoặc **"Microsoft Windows Server 2019"**
6. Click **"Forward"**

### 3.4. Cấu hình tài nguyên:

#### Cho SQL Server 2019 - Yêu cầu tối thiểu:
- **Memory**: 4096 MB (4GB) - có thể tăng lên 8192 MB nếu RAM máy cho phép
- **CPUs**: 2 cores - khuyến nghị 4 cores nếu có

Click **"Forward"**

### 3.5. Cấu hình ổ đĩa:
- **Enable storage**: ✓ (đã tick sẵn)
- **Create a disk image**: ✓ 
- **Disk size**: 40-50 GB (khuyến nghị 50GB)
  - SQL Server 2019 cần ~10GB
  - Windows cần ~20-25GB
  - SSMS cần ~1GB
  - Còn lại cho dữ liệu

Click **"Forward"**

### 3.6. Đặt tên và hoàn tất:
- **Name**: `Windows-SQL2019` (hoặc tên bạn thích)
- **✓ Tick vào**: "Customize configuration before install"
- Click **"Finish"**

### 3.7. Tùy chỉnh cấu hình (Quan trọng):

Cửa sổ cấu hình sẽ mở ra:

#### a) **CPUs**: 
- **Topology** → Manually set → Sockets: 1, Cores: 2-4, Threads: 1

#### b) **Boot Options**:
- **✓** Tick vào "CDROM" để boot từ ISO lần đầu
- Có thể tick "Enable boot menu" để dễ chọn boot device

#### c) **NIC (Network)**:
- **Network source**: "Virtual network 'default': NAT" (mặc định - OK)
- Hoặc "Bridge" nếu muốn VM có IP như máy thật trên mạng

#### d) **Video**:
- **Model**: QXL (mặc định - OK)
- Hoặc chọn "Virtio" nếu cài driver sau

#### e) **Display**:
- **Type**: Spice server (mặc định - OK)

Click **"Begin Installation"** ở góc trên bên trái

---

## 🪟 BƯỚC 4: CÀI ĐẶT WINDOWS

1. **VM sẽ khởi động từ ISO Windows**
2. **Chọn ngôn ngữ**: Vietnamese hoặc English
3. **Click "Install now"**
4. **Nhập product key**: 
   - Click "I don't have a product key" (cài được 30 ngày thử)
   - Hoặc dùng key nếu có
5. **Chọn phiên bản Windows**: 
   - Windows 10 Pro (khuyến nghị)
   - Windows Server 2019 Standard (nếu dùng Server)
6. **Accept license**
7. **Chọn "Custom: Install Windows only"**
8. **Chọn ổ đĩa** → Click "Next"
9. **Chờ cài đặt** (15-30 phút)
10. **Thiết lập Windows**: username, password, settings

---

## 📦 BƯỚC 5: CÀI ĐẶT SQL SERVER 2019

### 5.1. Download SQL Server 2019 (trong Windows VM):

**Mở browser trong VM và truy cập:**
- Link: https://www.microsoft.com/en-us/sql-server/sql-server-downloads
- Chọn: **"Developer"** (miễn phí, đầy đủ tính năng)
- Download file installer (~10MB - sẽ tải thêm khi cài)

### 5.2. Cài đặt SQL Server:

1. **Chạy file đã tải** (SQLServer2019-xxx.exe)
2. **Chọn kiểu cài đặt**:
   - **Basic**: Nhanh, cài đặt mặc định (khuyến nghị cho người mới)
   - **Custom**: Chọn các tính năng cụ thể
   - **Download Media**: Chỉ tải về không cài
3. **Nếu chọn Basic**:
   - Accept license
   - Chọn thư mục cài đặt
   - Click "Install"
   - Chờ tải và cài (10-20 phút)
4. **Ghi nhớ**:
   - Instance name: MSSQLSERVER (mặc định)
   - Connection string sẽ hiển thị sau khi cài xong

---

## 🔧 BƯỚC 6: CÀI ĐẶT SSMS (SQL Server Management Studio)

### 6.1. Download SSMS:

**Trong Windows VM:**
- Link: https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms
- Click **"Download SSMS"** (free)
- File size: ~600MB

### 6.2. Cài đặt SSMS:

1. **Chạy file**: SSMS-Setup-ENU.exe
2. **Click "Install"** 
3. **Chờ cài đặt** (5-10 phút)
4. **Click "Close"** khi hoàn tất
5. **Restart Windows** (nếu được yêu cầu)

### 6.3. Kết nối SQL Server bằng SSMS:

1. **Mở SSMS** từ Start Menu
2. **Cửa sổ Connect to Server**:
   - **Server type**: Database Engine
   - **Server name**: `localhost` hoặc `(local)` hoặc `.`
   - **Authentication**: Windows Authentication (mặc định)
   - Click **"Connect"**
3. **Thành công!** Bạn sẽ thấy Object Explorer với databases

---

## 🎯 BƯỚC 7: TỐI ƯU HÓA (TÙY CHỌN)

### 7.1. Cài VirtIO Drivers (Cải thiện hiệu suất):

1. Download VirtIO drivers ISO:
   - Link: https://fedorapeople.org/groups/virt/virtio-win/direct-downloads/stable-virtio/virtio-win.iso
2. Mount ISO trong VM (như mount CD)
3. Cài driver từ ISO
4. Tắt VM
5. Trong virt-manager, đổi disk bus sang "VirtIO", network model sang "VirtIO"
6. Khởi động lại VM

### 7.2. Cấu hình Shared Folder (Chia sẻ file giữa Linux host và Windows VM):

**Dùng SPICE WebDAV:**
1. Trong VM Details → Add Hardware → Channel
2. Name: org.spice-space.webdav.0
3. Trong Windows, cài "spice-webdavd" service
4. Map network drive trong Windows

### 7.3. Snapshot VM (Sao lưu trạng thái):

```bash
# Trong terminal Linux
virsh snapshot-create-as Windows-SQL2019 "Fresh_Install" "After Windows and SQL Server installation"

# List snapshots
virsh snapshot-list Windows-SQL2019

# Restore snapshot
virsh snapshot-revert Windows-SQL2019 "Fresh_Install"
```

---

## 📝 YÊU CẦU HỆ THỐNG CHO SQL SERVER 2019

### Tối thiểu:
- **OS**: Windows 10, Windows Server 2016+
- **CPU**: x64, 1.4 GHz
- **RAM**: 512 MB (nhưng khuyến nghị 4GB+)
- **Disk**: 6 GB

### Khuyến nghị để chạy tốt:
- **RAM**: 4-8 GB
- **CPU**: 2-4 cores
- **Disk**: 40-50 GB
- **OS**: Windows Server 2019 hoặc Windows 10 Pro

---

## ❓ XỬ LÝ SỰ CỐ

### VM không khởi động:
```bash
# Kiểm tra log
virsh list --all
journalctl -xe | grep libvirt
```

### Không kết nối được SQL Server:
- Kiểm tra SQL Server service đã chạy chưa (Services.msc)
- Kiểm tra firewall Windows
- Thử kết nối với: `localhost`, `127.0.0.1`, `(local)`, hoặc tên máy

### VM chạy chậm:
- Tăng RAM và CPU cho VM
- Cài VirtIO drivers
- Tắt các hiệu ứng đồ họa trong Windows

---

## 📚 TÀI LIỆU THAM KHẢO

- SQL Server 2019 Documentation: https://learn.microsoft.com/en-us/sql/sql-server/
- SSMS Documentation: https://learn.microsoft.com/en-us/sql/ssms/
- KVM/QEMU Documentation: https://www.linux-kvm.org/
- virt-manager: https://virt-manager.org/

---

## 🆘 HỖ TRỢ

Nếu gặp vấn đề, kiểm tra:
1. Log của libvirt: `journalctl -u libvirtd`
2. VM console: Click đúp vào VM trong virt-manager
3. SQL Server error log: Trong SSMS → Management → SQL Server Logs

---

**Chúc bạn cài đặt thành công! 🎉**
