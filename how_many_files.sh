
#!/bin/bash

# 检查参数个数
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path>"
    exit 1
fi

path="$1"

# 检查路径是否存在且为目录
if [ ! -d "$path" ]; then
    echo "Error: '$path' is not a valid directory."
    exit 2
fi

# 用 find 查找第一层普通文件，不递归，再用 wc -l 计数
count=$(find "$path" -maxdepth 1 -type f | wc -l)

echo "$count"
