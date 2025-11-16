#!/bin/bash

# 检查参数
if [ $# -ne 2 ]; then
    echo "用法: $0 <csv文件路径> <目标文件夹路径>"
    exit 1
fi

CSV_FILE="$1"
DEST_DIR="$2"

# 基础检查
if [ ! -f "$CSV_FILE" ]; then
    echo "错误: CSV文件不存在: $CSV_FILE"
    exit 1
fi

mkdir -p "$DEST_DIR"

# 逐行处理CSV文件
while IFS=',' read -r full_file_path _; do
    # 清理文件名（去除首尾空格和引号）
    clean_path=$(echo "$full_file_path" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')

    # 跳过空行或可能存在的标题行
    [[ -z "$clean_path" || "$clean_path" == "文件名" ]] && continue

    # 检查文件是否存在
    if [ ! -f "$clean_path" ]; then
        echo "警告: 文件不存在，跳过: $clean_path"
        continue
    fi

    # 执行移动操作
    if mv "$clean_path" "$DEST_DIR"/ 2>/dev/null; then
        echo "已移动: $clean_path -> $DEST_DIR/"
    else
        echo "错误: 移动失败: $clean_path"
    fi

done < "$CSV_FILE"

echo "文件移动操作完成。"