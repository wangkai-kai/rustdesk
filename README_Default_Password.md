# RustDesk 默认密码定制版

## 功能说明

这个定制版本的 RustDesk 已经将默认固定密码设置为 **"Admin1234"**。

## 修改内容

### 1. 核心配置修改
- **文件**: `libs/hbb_common/src/config.rs`
- **修改**: 在 `get_permanent_password()` 函数中添加默认密码逻辑
- **效果**: 当没有设置固定密码时，自动使用 "Admin1234" 作为默认密码

### 2. UI接口修改
- **文件**: `src/ui_interface.rs`
- **修改**: 在 `permanent_password()` 函数中确保所有平台都有默认密码
- **效果**: 桌面端和移动端都会自动设置默认密码

### 3. Flutter接口修改
- **文件**: `src/flutter_ffi.rs`
- **修改**: 在 `main_get_permanent_password()` 函数中添加默认密码检查
- **效果**: Flutter界面也能正确显示默认密码

## 编译方法

### Windows
```bash
# 使用提供的批处理文件
build_with_default_password.bat
```

### Linux/macOS
```bash
# 使用提供的shell脚本
chmod +x build_with_default_password.sh
./build_with_default_password.sh
```

### 手动编译
```bash
# 设置环境变量
export RUSTDESK_DEFAULT_PASSWORD="Admin1234"  # Linux/macOS
set RUSTDESK_DEFAULT_PASSWORD=Admin1234        # Windows

# 编译
cargo build --release --features "flutter,hwcodec,vram"
```

## 使用说明

1. **首次启动**: 编译后的程序在首次启动时会自动设置默认密码 "Admin1234"
2. **连接方式**: 其他用户可以直接使用密码 "Admin1234" 连接到您的设备
3. **密码修改**: 您仍然可以在设置中修改密码为其他值
4. **安全性**: 请根据实际使用场景考虑密码安全性

## 验证方法

启动程序后：
1. 查看设置中的"固定密码"字段，应该显示 "Admin1234"
2. 检查日志文件，应该看到 "Default password Admin1234 set successfully" 的信息
3. 使用另一台设备尝试连接，验证密码确实为 "Admin1234"

## 技术细节

### 默认密码设置逻辑
```rust
// 在 get_permanent_password() 中
if password.is_empty() {
    password = "Admin1234".to_owned();
    log::info!("Using default permanent password: Admin1234");
}
```

### 跨平台支持
- **桌面端** (Windows/Linux/macOS): 通过 IPC 通信设置
- **移动端** (Android/iOS): 直接设置配置
- **Flutter界面**: 通过 FFI 接口获取

### 日志记录
程序会在以下情况记录默认密码设置：
- 首次启动且密码为空时
- 通过 Flutter FFI 调用时
- 通过 IPC 通信时

## 注意事项

1. **安全性**: "Admin1234" 是一个相对简单的密码，在生产环境中建议修改
2. **兼容性**: 所有修改都向后兼容，不会影响现有配置
3. **可定制**: 如需修改默认密码，只需更改代码中的 "Admin1234" 字符串
4. **编译要求**: 确保启用 `flutter` 特性以支持完整的UI功能

## 自定义默认密码

如需修改默认密码为其他值，请按以下步骤：

1. 在 `libs/hbb_common/src/config.rs` 中搜索 "Admin1234"
2. 替换为新的默认密码
3. 在 `src/ui_interface.rs` 中进行相同替换
4. 在 `src/flutter_ffi.rs` 中进行相同替换
5. 重新编译

## 故障排除

如果默认密码未生效：
1. 检查编译时是否启用了正确的特性
2. 查看日志文件确认是否有错误信息
3. 验证配置文件是否存在损坏
4. 尝试删除配置文件重新启动

## 版本信息

- **基于**: RustDesk 最新版本
- **修改日期**: 2025-12-15
- **兼容性**: 支持 Windows/Linux/macOS/Android/iOS