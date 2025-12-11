#!/bin/bash
# 删除 /home/richard/project/SAT_benchmark/SATLIB 下所有 *.tar.gz 文件

TARGET_DIR="/home/richard/project/SAT_benchmark/SATLIB"

# 如果目录不存在，直接退出
if [ ! -d "$TARGET_DIR" ]; then
    echo "目录不存在: $TARGET_DIR"
    exit 1
fi

echo "将删除目录 $TARGET_DIR 下所有 *.tar.gz 文件："
find "$TARGET_DIR" -maxdepth 1 -type f -name "*.tar.gz"

read -p "确认删除吗？(y/N): " confirm
if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "已取消。"
    exit 0
fi

# 真正删除
find "$TARGET_DIR" -maxdepth 1 -type f -name "*.tar.gz" -delete
echo "删除完成。"