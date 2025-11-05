# Virtual Machine Setup - Windows + SQL Server 2019

## 📂 Cấu trúc thư mục

```
Virtual_Machine/
├── ISO/                          # Thư mục chứa file Windows ISO (cần tải về)
├── VMs/                          # Thư mục chứa virtual machine images
├── README.md                     # File này
├── HUONG_DAN_CHI_TIET.md        # Hướng dẫn chi tiết từng bước (TIẾNG VIỆT)
├── setup_windows_vm.sh           # Script hướng dẫn cài VM
├── cleanup_conda_base.sh         # Script dọn dẹp môi trường conda base
├── start_vm_manager.sh           # Script mở virt-manager nhanh
└── conda_base_backup_*.txt       # Backup danh sách gói conda base
```

## 🚀 BẮT ĐẦU NHANH

### Bước 1: Cấp quyền cho user (BẮT BUỘC - chỉ làm 1 lần)

```bash
sudo usermod -aG libvirt,kvm $USER
```

**SAU ĐÓ LOGOUT VÀ LOGIN LẠI** để quyền có hiệu lực!

### Bước 2: Tải Windows ISO

Chọn một trong các tùy chọn:

- **Windows 10**: https://www.microsoft.com/en-us/software-download/windows10
- **Windows 11**: https://www.microsoft.com/en-us/software-download/windows11  
- **Windows Server 2019** (khuyến nghị): https://www.microsoft.com/en-us/evalcenter/evaluate-windows-server-2019

Lưu vào: `~/Virtual_Machine/ISO/`

### Bước 3: Tạo VM

```bash
./start_vm_manager.sh
```

Hoặc:
```bash
virt-manager
```

### Bước 4: Cài đặt trong Windows VM

1. **SQL Server 2019 Developer** (miễn phí):
   - https://www.microsoft.com/en-us/sql-server/sql-server-downloads
   
2. **SSMS** (SQL Server Management Studio):
   - https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms

## 📋 YÊU CẦU HỆ THỐNG

### Cho VM:
- **RAM**: 4GB tối thiểu (khuyến nghị 8GB)
- **CPU**: 2-4 cores
- **Disk**: 40-50GB
- **OS**: Windows 10/11 hoặc Windows Server 2019

### Đã có sẵn trên hệ thống:
- ✅ QEMU/KVM
- ✅ virt-manager
- ✅ 42GB dung lượng trống

## 📚 TÀI LIỆU

- **Hướng dẫn chi tiết**: [HUONG_DAN_CHI_TIET.md](HUONG_DAN_CHI_TIET.md)
- **SQL Server 2019 Docs**: https://learn.microsoft.com/en-us/sql/sql-server/
- **SSMS Docs**: https://learn.microsoft.com/en-us/sql/ssms/

## 🔧 SCRIPT HỖ TRỢ

### 1. `start_vm_manager.sh`
Kiểm tra quyền và mở virt-manager:
```bash
./start_vm_manager.sh
```

### 2. `setup_windows_vm.sh`
Hiển thị hướng dẫn nhanh về cài đặt VM:
```bash
./setup_windows_vm.sh
```

### 3. `cleanup_conda_base.sh`
Hướng dẫn dọn dẹp môi trường conda base (tùy chọn):
```bash
./cleanup_conda_base.sh
```

## 📊 TÌNH TRẠNG MÔI TRƯỜNG BASE

Môi trường base hiện có **12GB** và chứa rất nhiều gói ML/AI:
- TensorFlow, PyTorch + CUDA libraries
- OpenCV, Ultralytics (YOLO)
- Scikit-learn, Pandas, Matplotlib
- Và nhiều gói khác...

**Khuyến nghị**: Tạo môi trường riêng cho ML/AI, giữ base sạch sẽ.

Xem chi tiết: `./cleanup_conda_base.sh`

## ❓ XỬ LÝ SỰ CỐ

### VM không khởi động:
```bash
virsh list --all
journalctl -xe | grep libvirt
```

### Kiểm tra quyền KVM:
```bash
groups
# Phải thấy "libvirt" và "kvm"
```

### Kiểm tra KVM support:
```bash
ls -l /dev/kvm
lsmod | grep kvm
```

## 🎯 CẤU HÌNH KHUYẾN NGHỊ

### Cho SQL Server 2019:
- **OS**: Windows Server 2019 (tốt nhất)
- **RAM**: 4-8GB
- **CPU**: 2-4 cores  
- **Disk**: 50GB
- **Network**: NAT (mặc định) hoặc Bridge

### Tối ưu hóa:
- Cài VirtIO drivers để tăng hiệu suất
- Tạo snapshot sau khi cài xong Windows
- Tắt các hiệu ứng đồ họa không cần thiết trong Windows

## 📞 HỖ TRỢ

Nếu gặp vấn đề, kiểm tra:
1. File hướng dẫn chi tiết: `HUONG_DAN_CHI_TIET.md`
2. Log hệ thống: `journalctl -u libvirtd`
3. VM console trong virt-manager

---

**Chúc bạn cài đặt thành công! 🎉**
