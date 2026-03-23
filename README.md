# AutoHotkey-CloseUserProcesses

这是一个基于 **AutoHotkey v2** 的脚本，用于快速关闭非系统关键进程的用户进程，并自动重启 **explorer.exe**。  

> ⚠️ **警告**：此脚本会关闭大量用户进程，误操作可能导致数据丢失或系统不稳定。请确保已保存所有重要工作。

---

## 功能

- 自动列出当前系统中的进程。
- 根据白名单和系统目录过滤关键系统进程。
- 关闭非系统、非白名单的用户进程。
- 自动重启 `explorer.exe`。
- 托盘提示显示关闭的进程数量。

---

## 安装要求

1. 安装 **AutoHotkey v2**（与 v1.x 不兼容）  
   官方下载地址: [https://www.autohotkey.com/](https://www.autohotkey.com/)

2. 将脚本保存为 `.ahk` 文件，例如：  
   ```text
   CloseUserProcesses.ahk
