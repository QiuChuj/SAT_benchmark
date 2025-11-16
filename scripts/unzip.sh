#!/bin/bash

# 定义源目录和目标目录（默认为源目录下创建解压文件夹）
source_dir="/home/richard/project/SAT_benchmark/SATLIB"
destination_dir="$source_dir"  # 解压到同一目录，可修改为其他路径

# 检查源目录是否存在
if [ ! -d "$source_dir" ]; then
    echo "错误：源目录 '$source_dir' 不存在！" >&2
    exit 1
fi

# 创建目标目录（如果不存在）
mkdir -p "$destination_dir" || {
    echo "错误：无法创建目标目录 '$destination_dir'，请检查权限。" >&2
    exit 1
}

# 进入源目录
cd "$source_dir" || {
    echo "错误：无法进入源目录 '$source_dir'。" >&2
    exit 1
}

# 检查是否有.tar.gz文件
if [ -z "$(find . -maxdepth 1 -name '*.tar.gz' -print -quit)" ]; then
    echo "提示：在 '$source_dir' 中未找到任何 .tar.gz 文件。"
    exit 0
fi

# 循环处理每个.tar.gz文件
for file in *.tar.gz; do
    # 提取文件名（去掉.tar.gz后缀）
    dir_name="${file%.tar.gz}"
    
    # 跳过非文件项（如目录）
    if [ ! -f "$file" ]; then
        continue
    fi
    
    echo "正在解压: $file → $dir_name/"
    
    # 创建目标文件夹
    if mkdir -p "$destination_dir/$dir_name"; then
        # 解压到指定目录，并检查是否成功
        if tar -xzf "$file" -C "$destination_dir/$dir_name" 2>/dev/null; then
            echo "  成功: $file 已解压到 $destination_dir/$dir_name/"
        else
            echo "  警告: $file 解压失败（可能文件损坏或格式错误）" >&2
        fi
    else
        echo "  错误: 无法创建目录 '$destination_dir/$dir_name'" >&2
    fi
done

echo "解压操作完成！"