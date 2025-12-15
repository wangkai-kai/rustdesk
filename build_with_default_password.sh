#!/bin/bash

echo "Building RustDesk with default password: Admin1234"
echo

# 设置环境变量确保默认密码
export RUSTDESK_DEFAULT_PASSWORD="Admin1234"

# 编译项目
echo "Building..."
cargo build --release --features "flutter,hwcodec,vram"

echo
echo "Build completed!"
echo "The default password has been set to: Admin1234"
echo
echo "The executable will be located in: target/release/rustdesk"
echo