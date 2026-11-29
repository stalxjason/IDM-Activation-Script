# 注意

## 本项目已归档，不再维护。

作者已改用 FDM，不想再持续应对 IDM 新出现的提示。

------------------------------------------------------------------------

## IDM 激活脚本（IAS）简体中文汉化版

一个用于激活 [Internet Download Manager](https://www.internetdownloadmanager.com/) 或重置其试用期的开源工具。

本仓库已将主脚本 `IAS.cmd` 的菜单、提示和输出信息汉化，并提供适配中文编码的 `IAS.ps1` 在线启动器。

## 功能

- 通过注册表项锁定方式冻结 IDM 试用期或进行激活
- 安装 IDM 更新后，激活和试用状态仍可保留
- 重置 IDM 试用期
- 完全开源
- 基于透明的批处理脚本

## IAS 最新发布版本

最后发布版本——v1.2（2024 年 2 月 12 日）\
[GitHub](https://github.com/WindowsAddict/IDM-Activation-Script) - [BitBucket](https://bitbucket.org/WindowsAddict/idm-activation-script/)

## 下载与使用方法

- 首先全新安装 [Internet Download Manager](https://www.internetdownloadmanager.com/)。如果之前安装过破解或补丁，请确保已将其移除或卸载。
- 然后按照以下步骤操作。

## 注意事项

-   📌 脚本中的激活选项目前无法正常工作，请使用“冻结试用”选项，将 30 天试用期永久锁定。

### 方法一——PowerShell

（推荐）

- 右键单击 Windows 开始菜单，选择 PowerShell 或“终端”（不是 CMD）。
- 复制并粘贴以下代码，然后按 Enter 键\
  `iwr -useb https://raw.githubusercontent.com/stalxjason/IDM-Activation-Script/main/IAS.ps1 | iex`
- 如果主地址无法连接，可改用备用命令\
  `iwr -useb https://github.com/stalxjason/IDM-Activation-Script/raw/refs/heads/main/IAS.ps1 | iex`
- 启动器会下载并运行本仓库的汉化版脚本，随后按照屏幕上的说明操作即可。

### 方法二——传统方式

- 从 [GitHub](https://github.com/stalxjason/IDM-Activation-Script/archive/refs/heads/main.zip) 下载本仓库的汉化版文件。
- 右键单击下载的 ZIP 文件并解压。
- 在解压后的文件夹中，运行名为 `IAS.cmd` 的文件。
- 随后会显示激活选项，按照屏幕上的说明操作即可。

## 功能说明

#### 冻结试用

- IDM 提供 30 天试用期。使用脚本中的此选项可以永久锁定该试用期，无需再次重置，试用也不会过期。
- 应用此选项时需要连接互联网。
- 可以直接安装 IDM 更新，无需再次冻结试用期。

#### 激活

（*目前无法正常工作）

- 此脚本使用注册表锁定方式激活 Internet Download Manager（IDM）。
- 激活时需要连接互联网。
- 可以直接安装 IDM 更新，无需再次激活。
- 激活后，如果 IDM 在某些情况下开始显示激活提示，只需再次运行激活选项，无需使用重置选项。

#### 重置 IDM 激活 / 试用状态

- Internet Download Manager 提供 30 天试用期，你可以随时使用此脚本重置其激活 / 试用状态。
- 如果 IDM 报告虚假序列号或其他类似错误，也可以使用此选项恢复状态。

#### 操作系统要求

- 本项目支持 Windows 7/8/8.1/10/11 及对应的 Server 版本。
- 通过 PowerShell 运行 IAS 的方式支持 Windows 8 及更高版本。

#### 高级用法

- 要以无人值守模式激活，请使用 `/act` 参数运行脚本。
- 要以无人值守模式冻结试用，请使用 `/frz` 参数运行脚本。
- 要以无人值守模式重置，请使用 `/res` 参数运行脚本。

## 工作原理

- IDM 将试用和激活相关的数据存储在多个注册表项中。其中一些注册表项会被锁定以防止篡改，数据则按特定模式存储，用于跟踪虚假序列号问题和剩余试用天数。为了完成激活，此脚本会触发 IDM 进行几次下载，从而生成这些注册表项，然后识别并锁定它们，使 IDM 无法修改和查看。这样，IDM 就无法显示“使用虚假序列号激活”的警告。

## 故障排除

- 浏览器集成修复：[Chrome](https://www.internetdownloadmanager.com/register/new_faq/bi9.html) - [Firefox](https://www.internetdownloadmanager.com/register/new_faq/bi4.html)
- 携带截图在 [GitHub](https://github.com/WindowsAddict/IDM-Activation-Script) 上提交问题。

## 更新日志

#### v1.2

- 恢复了激活选项，注册信息会使用随机生成的姓名、电子邮箱和密钥；同时增加了警告，说明该功能对部分用户无效，建议使用“冻结试用”选项。

#### v1.1

- IDM 6.42b3 更新开始在使用 IAS 激活时弹出虚假序列号提示，因此移除了激活选项，并改为提供“冻结试用”选项，以永久锁定 30 天试用期。
- 现在脚本使用 PowerShell 禁用 CMD 窗口的快速编辑模式，而不再通过修改注册表实现。感谢 @abbodi1406 提供代码，感谢 @awuctl 提供思路。
- 为避免终端应用影响而通过 conhost.exe 重新启动脚本的代码，现已合并到禁用快速编辑模式的代码中，感谢 @abbodi1406。

#### v1.0

- 增加了从终端应用运行时通过 conhost.exe 重新启动脚本的代码。
- 修复了获取当前用户账户 SID 时的问题。

#### v0.9

- 修复了脚本无法在非管理员用户账户中激活和重置 IDM 的问题。
- 修复了脚本错误显示 IDM 已激活的问题。
- 修复了可能出现虚假序列号弹窗的问题。脚本还会显示提示，告知用户无需使用重置选项，只需再次运行激活选项。
- 修复了某些地区因 GitHub 被封锁而导致启动 IAS 的 PowerShell 代码无法工作的问题。现在会使用新的 [BitBucket](https://bitbucket.org/WindowsAddict/idm-activation-script/) 仓库作为备用链接。
- IDM 注册表扫描和锁定代码现已改用 PowerShell 编写。
- 脚本中增加了更新检查代码。
- 脚本现在会临时禁用快速编辑模式，因为用户经常会单击脚本窗口内部，导致脚本暂停。
- 脚本会在对 CLSID 注册表项执行操作前进行备份。
- 增加了多项错误检查，以便更准确地识别问题。

#### v0.8

- 将项目迁移至 [GitHub](https://github.com/WindowsAddict/IDM-Activation-Script) 和 [massgrave.dev](https://massgrave.dev/idm-activation-script.html)。
- 修复了一些小问题。
- 增加了提示信息：脚本删除大量注册表项时，会告知用户正在删除空注册表项。

## 截图

![](https://massgrave.dev/images/IAS.png?raw=true)

![](https://massgrave.dev/images/IAS_Freeze_Trial.png?raw=true)

## 致谢

| 人员 | 贡献 |
|----------------------|--------------------------------------------------|
| Dukun Cabul | IDM 试用重置和激活逻辑的最初研究者，并为这些方法制作了 AutoIt 工具 [IDM-AIO_2020_Final](https://nsaneforums.com/topic/371047-discussion-internet-download-manager-fixes/page/8/#comment-1632062) |
| AveYo（又名 BAU） | [精简的 reg_own 代码片段](https://pastebin.com/XTPt0JSC) |
| [abbodi1406](https://github.com/abbodi1406) | 协助编写代码 |
| WindowsAddict | IAS 作者 |

同时感谢所有 IAS 用户的关注、反馈和帮助。

------------------------------------------------------------------------

用爱制作 ❤️
