#!/bin/bash

# Script hướng dẫn cài đặt Windows VM cho SQL Server 2019
# Yêu cầu: virt-manager, qemu-kvm đã được cài đặt

echo "=== HƯỚNG DẪN CÀI ĐẶT WINDOWS VM CHO SQL SERVER 2019 ==="
echo ""
echo "Bước 1: Download Windows ISO"
echo "----------------------------------------"
echo "Truy cập: https://www.microsoft.com/en-us/software-download/windows10"
echo "Hoặc Windows 11: https://www.microsoft.com/en-us/software-download/windows11"
echo "Hoặc dùng Windows Server 2019 (khuyến nghị cho SQL Server)"
echo ""
echo "Lưu file ISO vào thư mục: $HOME/Virtual_Machine/ISO/"
echo ""

# Tạo thư mục cho VM
mkdir -p $HOME/Virtual_Machine/ISO
mkdir -p $HOME/Virtual_Machine/VMs

echo "Bước 2: Kiểm tra hỗ trợ ảo hóa"
echo "----------------------------------------"
if [ -e /dev/kvm ]; then
    echo "✓ KVM được hỗ trợ"
else
    echo "✗ KVM không được hỗ trợ - Cần bật VT-x/AMD-V trong BIOS"
fi

# Kiểm tra quyền user
if groups | grep -q "libvirt\|kvm"; then
    echo "✓ User đã có quyền sử dụng KVM"
else
    echo "! Cần thêm user vào group libvirt:"
    echo "  sudo usermod -aG libvirt,kvm $USER"
    echo "  (Sau đó logout và login lại)"
fi

echo ""
echo "Bước 3: Tạo VM bằng virt-manager"
echo "----------------------------------------"
echo "1. Mở virt-manager:"
echo "   virt-manager"
echo ""
echo "2. Click 'Create a new virtual machine'"
echo ""
echo "3. Chọn 'Local install media (ISO image or CDROM)'"
echo "   - Browse và chọn file Windows ISO bạn đã tải"
echo ""
echo "4. Cấu hình tài nguyên (khuyến nghị cho SQL Server 2019):"
echo "   - Memory: 4096 MB (4GB) - tối thiểu"
echo "   - CPUs: 2-4 cores"
echo "   - Disk: 40-50 GB (định dạng qcow2)"
echo ""
echo "5. Đặt tên VM: 'Windows-SQL2019'"
echo ""
echo "6. Tick vào 'Customize configuration before install'"
echo "   - Network: NAT hoặc Bridge"
echo "   - Display: Spice hoặc VNC"
echo "   - Video: QXL hoặc Virtio"
echo ""
echo "7. Click 'Begin Installation' và cài Windows"
echo ""

echo "Bước 4: Sau khi cài Windows"
echo "----------------------------------------"
echo "1. Download SQL Server 2019 Developer Edition (miễn phí):"
echo "   https://www.microsoft.com/en-us/sql-server/sql-server-downloads"
echo ""
echo "2. Download SSMS (SQL Server Management Studio):"
echo "   https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms"
echo ""
echo "3. Cài đặt trong Windows VM:"
echo "   - Chạy file cài đặt SQL Server 2019"
echo "   - Chọn 'Basic' hoặc 'Custom' installation"
echo "   - Chạy file cài đặt SSMS"
echo ""

echo "Bước 5: Tối ưu hóa (tùy chọn)"
echo "----------------------------------------"
echo "- Cài VirtIO drivers cho hiệu suất tốt hơn:"
echo "  https://github.com/virtio-win/virtio-win-pkg-scripts/blob/master/README.md"
echo ""
echo "- Cấu hình shared folder giữa host và guest (nếu cần)"
echo ""

echo "=== KẾT THÚC HƯỚNG DẪN ==="
echo ""
echo "Để bắt đầu, chạy: virt-manager"
