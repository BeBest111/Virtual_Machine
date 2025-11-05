#!/bin/bash

# Script nhanh để kiểm tra và mở virt-manager

echo "=== KIỂM TRA QUYỀN VÀ MỞ VIRT-MANAGER ==="
echo ""

# Kiểm tra user có trong group libvirt/kvm chưa
if groups | grep -q "libvirt\|kvm"; then
    echo "✓ User đã có quyền sử dụng KVM"
    echo ""
    echo "Đang mở virt-manager..."
    virt-manager &
    echo ""
    echo "✓ virt-manager đã được mở"
    echo ""
    echo "Các bước tiếp theo:"
    echo "1. Click 'Create a new virtual machine'"
    echo "2. Chọn ISO Windows đã tải"
    echo "3. Cấu hình: 4GB RAM, 2-4 CPU cores, 40-50GB disk"
    echo "4. Cài Windows và sau đó cài SQL Server 2019 + SSMS"
    echo ""
    echo "Xem hướng dẫn chi tiết tại: ~/Virtual_Machine/HUONG_DAN_CHI_TIET.md"
else
    echo "✗ User chưa có quyền sử dụng KVM"
    echo ""
    echo "Cần chạy lệnh sau và LOGOUT/LOGIN lại:"
    echo "  sudo usermod -aG libvirt,kvm $USER"
    echo ""
    echo "Sau khi logout và login lại, chạy script này lần nữa."
    exit 1
fi
