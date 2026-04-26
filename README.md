# Echo Redis Module

<div align="center">

![Redis Module](https://img.shields.io/badge/Redis-Module-dc382d?style=flat-square&logo=redis)
![C99](https://img.shields.io/badge/C-C99-blue?style=flat-square&logo=c)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

一个简单优雅的Redis模块示例，实现了回声命令功能

</div>

---

## 📋 目录

- [功能特性](#-功能特性)
- [快速开始](#-快速开始)
- [使用示例](#-使用示例)
- [项目结构](#-项目结构)
- [开发指南](#-开发指南)
- [技术栈](#-技术栈)
- [注意事项](#-注意事项)
- [贡献指南](#-贡献指南)
- [许可证](#-许可证)

---

## ✨ 功能特性

- 🚀 **高性能**: 基于Redis Module API，原生C语言实现
- 🎯 **简单易用**: 简洁的API设计，易于理解和使用
- 🔧 **可扩展**: 良好的代码结构，方便添加新功能
- 📝 **完整文档**: 详细的注释和使用说明

## 🚀 快速开始

### 环境要求

- Redis 4.0 或更高版本
- GCC 编译器（支持C99标准）
- macOS / Linux 系统

### 编译安装

```bash
# 克隆仓库
git clone <your-repository-url>
cd redis-module

# 编译模块
chmod +x build.sh
./build.sh
```

编译成功后会生成 `echo.so` 文件。

### 加载模块

#### 方式一：命令行加载

```bash
redis-server --loadmodule /path/to/echo.so
```

#### 方式二：运行时加载

```bash
# 启动Redis后，在redis-cli中执行
127.0.0.1:6379> MODULE LOAD /path/to/echo.so
OK

# 带参数加载
127.0.0.1:6379> MODULE LOAD /path/to/echo.so 11 22 33
OK
```

#### 方式三：配置文件加载

在 `redis.conf` 中添加：

```conf
loadmodule /path/to/echo.so
```

## 💡 使用示例

### 基本用法

```bash
# 连接到Redis
redis-cli

# 执行echo命令
127.0.0.1:6379> ECHO.ECHO hello world
1) "hello"
2) "world"
3) (integer) 20180119

# 单个参数
127.0.0.1:6379> ECHO.ECHO test
1) "test"
2) (integer) 20180119

# 多个参数
127.0.0.1:6379> ECHO.ECHO foo bar baz
1) "foo"
2) "bar"
3) "baz"
4) (integer) 20180119
```

### 卸载模块

```bash
127.0.0.1:6379> MODULE UNLOAD echo
OK
```

## 📁 项目结构

```
redis-module/
├── echo.c              # 模块源代码
├── redismodule.h       # Redis模块API头文件
├── build.sh            # 编译脚本
├── redis.conf          # Redis配置文件示例
├── reload.md           # 模块重载命令参考
└── README.md           # 项目说明文档
```

### 文件说明

| 文件 | 说明 |
|------|------|
| `echo.c` | 模块核心源代码，包含命令实现和注册逻辑 |
| `redismodule.h` | Redis Module API头文件，提供所有API定义 |
| `build.sh` | 自动化编译脚本，一键生成 `.so` 文件 |
| `redis.conf` | Redis服务器配置文件 |
| `reload.md` | 模块热重载操作指南 |

## 技术栈

- C99
- Redis Module API v1
- GCC编译器

## 注意事项

1. 需要Redis 4.0或更高版本支持模块功能
2. 编译时需要确保系统已安装GCC
3. 模块命令标记为 `readonly fast`,适合只读场景

## 🛠️ 开发指南

### 添加新命令

在 `RedisModule_OnLoad` 函数中注册新命令：

```c
// 定义新的命令处理函数
int MyNewCommand_RedisCommand(RedisModuleCtx *ctx, RedisModuleString **argv, int argc) {
    // 参数验证
    if (argc < 2) {
        return RedisModule_WrongArity(ctx);
    }
    
    // 命令逻辑实现
    // ...
    
    return REDISMODULE_OK;
}

// 在 RedisModule_OnLoad 中注册
if (RedisModule_CreateCommand(ctx, "echo.mycommand",
    MyNewCommand_RedisCommand, "readonly fast", 0, 0, 0) == REDISMODULE_ERR) {
    return REDISMODULE_ERR;
}
```

### 命令标志说明

| 标志 | 说明 |
|------|------|
| `readonly` | 只读命令，不会修改数据 |
| `fast` | 快速命令，时间复杂度 O(1) |
| `write` | 写命令，会修改数据 |
| `admin` | 管理命令，需要特殊权限 |

### 日志输出

使用 Redis 内置日志系统：

```c
// 不同级别的日志
RedisModule_Log(ctx, "debug", "Debug message: %s", value);
RedisModule_Log(ctx, "verbose", "Verbose message");
RedisModule_Log(ctx, "notice", "Notice message: %d", number);
RedisModule_Log(ctx, "warning", "Warning!");
```

日志会输出到 Redis 服务器的日志文件中。

### 内存管理

```c
// 使用 Redis 的内存分配器（推荐）
void *ptr = RedisModule_Alloc(size);
ptr = RedisModule_Realloc(ptr, new_size);
RedisModule_Free(ptr);

// 启用自动内存管理
RedisModule_AutoMemory(ctx);
```

## 🏗️ 技术栈

- **语言**: C99
- **API**: Redis Module API v1
- **编译器**: GCC
- **平台**: Linux / macOS
- **依赖**: Redis 4.0+

## ⚠️ 注意事项

1. **版本兼容性**: 需要 Redis 4.0 或更高版本才能使用模块功能
2. **线程安全**: 确保在多线程环境下正确使用 Redis Module API
3. **内存管理**: 建议使用 `RedisModule_AutoMemory` 或手动管理内存
4. **生产环境**: 在生产环境使用前请充分测试
5. **权限控制**: 合理设置命令权限，避免安全风险

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

---

<div align="center">

**如果这个项目对您有帮助，请给个 ⭐ Star！**

Made with ❤️ by [Your Name]

</div>
