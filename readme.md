# 学习笔记

这里存放我学习过程中的所有笔记，覆盖算法、操作系统、Git、Python、Redis、Java/Spring 等主题。
部分笔记由 AI 辅助整理，围绕我自己的疑惑点展开，尽量只记录重要的、容易忘的部分。

| 主题 | 目录 | 内容 |
| --- | --- | --- |
| 算法 | [Algorithm](Algorithm) | C++17 竞赛算法模板：数论、字符串、图论、数据结构、计算几何、题目索引 |
| 操作系统 | [OS_learning](OS_learning) | 《操作系统导论》(OSTEP) 读书笔记：进程、调度、内存、并发、文件系统、I/O |
| Git | [gits_learning](gits_learning) | 安装、概述、常用命令、分支、团队协作、GitHub |
| Python | [Python](Python) | 基础语法、列表、元组 |
| 其他 | [other](other) | cron 表达式、Maven、单体项目与微服务 |
| English | [English](English) | 英语单词积累 |
| Java / Spring | [java_deeplearning](java_deeplearning) | Spring 常用注解、MyBatis、jar 包、Java 操作 Redis |
| Redis | [redis](redis) | 数据类型、缓存穿透/击穿/雪崩、缓存一致性、分布式锁 |

---

## 算法

整理自《huihui 算法模板手册》（原 Notion 笔记「huihui大算法」），代码统一使用 C++17，`N` 按题目规模调整，模板可直接使用。

| 笔记 | 内容 |
| --- | --- |
| [第一章 通用框架](Algorithm/1通用框架.md) | 头文件与常用宏、快读快写、取模封装、inline |
| [第二章 数论](Algorithm/2数论.md) | 快速幂、矩阵快速幂、质数筛、欧拉函数、逆元、exgcd、整除分块、Miller-Rabin、异或哈希、组合数、FFT/NTT/FWT |
| [第三章 字符串](Algorithm/3字符串.md) | KMP、Z 算法、Manacher、字符串哈希、AC 自动机 |
| [第四章 图论](Algorithm/4图论.md) | 链式前向星、并查集、最短路、最小生成树、Tarjan SCC、LCA、DSU on Tree、树的直径与重心、树链剖分、二分图匹配、欧拉回路、网络流、费用流 |
| [第五章 数据结构](Algorithm/5数据结构.md) | 位运算技巧、ST 表、可持久化线段树、左偏树、线性基 |
| [第六章 计算几何](Algorithm/6计算几何.md) | 凸包（Andrew / Graham）、旋转卡壳 |
| [第七章 其他](Algorithm/7其他.md) | 三分、SOSDP、高斯消元 |
| [附录：题目索引](Algorithm/8题目索引.md) | 按主题分类的刷题清单 |

---

## 操作系统（OSTEP）

### 进程与 CPU 调度

| 笔记 | 内容 |
| --- | --- |
| [第 4 章：抽象——进程](OS_learning/4进程.md) | 进程是什么、为什么需要进程 |
| [第 5 章：插叙——进程 API](OS_learning/5进程API.md) | fork / exec / wait 等进程接口 |
| [第 6 章：受限直接执行](OS_learning/6直接执行.md) | 用户态与内核态、受限直接执行（LDE） |
| [第 7 章：进程调度问题整理](OS_learning/7进程调度问题整理.md) | 调度指标与基本策略的问答整理 |
| [第 8 章：调度——MLFQ](OS_learning/8调度.md) | 多级反馈队列 |
| [第 9 章：彩票调度](OS_learning/9彩票.md) | 比例份额调度、彩票机制的实现 |
| [第 10 章：多处理器调度](OS_learning/10多处理器调度.md) | 多核环境下的调度问题 |

### 内存虚拟化

| 笔记 | 内容 |
| --- | --- |
| [第 13 章：抽象——地址空间](OS_learning/11地址空间.md) | 虚拟内存与地址空间的概念 |
| [第 14 章：内存操作 API](OS_learning/14内存操作API.md) | malloc / free 与常见错误 |
| [第 15 章：地址转换](OS_learning/15地址转换.md) | 基址/界限寄存器与硬件支持 |
| [第 16 章：分段](OS_learning/16分段.md) | 分段机制 |
| [第 17 章：空闲空间管理](OS_learning/17空闲内存管理.md) | 空闲链表与分配策略 |
| [第 22 章：超越物理内存——策略](OS_learning/22内存替换策略.md) | 页面置换策略 |

### 并发

| 笔记 | 内容 |
| --- | --- |
| [第 26 章：并发——介绍](OS_learning/26进程.md) | 线程与并发的基本概念 |
| [第 28 章：锁](OS_learning/锁.md) | 锁的实现与并发控制 |

### 文件系统与 I/O

| 笔记 | 内容 |
| --- | --- |
| [第 36 章：I/O 设备](OS_learning/IO设备.md) | 设备交互与驱动程序 |
| [第 38 章：RAID](OS_learning/廉价冗余磁盘阵列%20RAID.md) | 廉价冗余磁盘阵列 |
| [第 39 章：插叙——文件和目录](OS_learning/39插叙：文件和目录.md) | 文件与目录相关接口 |
| [第 43 章：日志结构文件系统 LFS](OS_learning/日志结构文件系统%20LFS.md) | 日志结构文件系统的设计思想 |

---

## Git

按学习顺序排列：安装 → 概述 → 常用命令 → 分支 → 团队协作 → GitHub 操作。

| 笔记 | 内容 |
| --- | --- |
| [Git 安装](gits_learning/git安装.md) | 安装步骤 |
| [Git 概述](gits_learning/git概述.md) | 基本概念与工作原理 |
| [Git 常用命令](gits_learning/git常用命令.md) | 日常命令速查 |
| [Git 分支](gits_learning/git分支.md) | 分支的创建与合并 |
| [Git 团队协作](gits_learning/git团队协作.md) | 多人协作流程 |
| [GitHub 操作](gits_learning/github操作.md) | 远程仓库相关操作 |

---

## Python

| 笔记 | 内容 |
| --- | --- |
| [变量和运算符](Python/基础语法/变量和运算符.md) | 变量、数据类型、字符串 |
| [分支语句](Python/基础语法/分支语句.md) | if 分支 |
| [循环语句](Python/基础语法/循环语句.md) | while / for / range |
| [列表](Python/列表.md) | 列表的基本用法 |
| [元组](Python/元组.md) | 元组的基本用法 |

---

## 其他

| 笔记 | 内容 |
| --- | --- |
| [cron 表达式](other/cron表达式.md) | 定时任务表达式格式说明 |
| [Maven 子项目引用父项目 jar 包](other/maven子项目引用父项目jar包.md) | 父子 POM 的依赖继承 |
| [单体项目与微服务](other/单体项目与微服务.md) | 两种架构的对比 |

---

## English

| 笔记 | 内容 |
| --- | --- |
| [Part 1](English/part1.md) | 英语单词积累（持续更新） |

---

## Java / Spring

### Spring 常用注解

| 笔记 | 内容 |
| --- | --- |
| [@Bean](java_deeplearning/spring/Bean.md) | 方法级注解，把返回对象交给 Spring 管理 |
| [@Component](java_deeplearning/spring/Component.md) | 声明组件，交给组件扫描注册 |
| [@Configuration](java_deeplearning/spring/Configuration.md) | 声明配置类 |
| [@Transactional](java_deeplearning/spring/Transactional.md) | 声明式事务 |
| [@Scheduled](java_deeplearning/spring/@Scheduled.md) | 定时任务（需先开启 @EnableScheduling） |
| [@SpringBootApplication](java_deeplearning/spring/@SpringBootApplication.md) | 复合注解及其组成部分 |
| [Spring Cache](java_deeplearning/spring/Spring%20Cache.md) | Spring 缓存抽象 |
| [ThreadLocal](java_deeplearning/spring/ThreadLocal.md) | 待补充 |
| [HttpClient](java_deeplearning/spring/HttpClient.md) | Java HTTP 客户端用法 |
| [WebSocket](java_deeplearning/spring/websocket.md) | @ServerEndpoint 用法 |

### MyBatis

| 笔记 | 内容 |
| --- | --- |
| [什么是 MyBatis](java_deeplearning/mybatis/什么是MyBatis.md) | 持久层框架、Java 方法与 SQL 的映射 |

### 其他

| 笔记 | 内容 |
| --- | --- |
| [连接 Redis 数据库](java_deeplearning/java%20操作%20redis/连接redis数据库.md) | RedisTemplate 配置、Java 操作 Redis |
| [jar 包](java_deeplearning/jar包.md) | jar 包相关笔记 |

---

## Redis

### 基础

| 笔记 | 内容 |
| --- | --- |
| [Redis 特性](redis/redis特性.md) | 单线程、基于内存、持久化、集群等特性 |
| [NoSQL](redis/NoSQL.md) | NoSQL 与 Redis 的基本概念 |
| [Key 的层级结构](redis/key的层级结构.md) | 用冒号组织多层 key |

### 常见数据类型

| 笔记 | 内容 |
| --- | --- |
| [String](redis/常见数据类型/String常用命令和概念.md) | String 的常用命令与概念 |
| [List](redis/常见数据类型/List常见命令和相关概念.md) | List 的常用命令与概念 |
| [Hash](redis/常见数据类型/Hash常用命令和相关概念.md) | Hash 的常用命令与概念 |
| [Set](redis/常见数据类型/Set常见命令和概念.md) | Set 的常用命令与概念 |
| [ZSet](redis/常见数据类型/ZSet常用命令和概念.md) | ZSet 的常用命令与概念 |

### 缓存问题

| 笔记 | 内容 |
| --- | --- |
| [缓存穿透](redis/缓存穿透.md) | 缓存穿透的成因与解决方案 |
| [缓存击穿](redis/缓存击穿.md) | 缓存击穿的成因与解决方案 |
| [缓存雪崩](redis/缓存雪崩.md) | 缓存雪崩的成因与解决方案 |
| [缓存一致性](redis/一致性问题.md) | Cache Aside、先更新库再删缓存、最终一致性 |

### 分布式锁

| 笔记 | 内容 |
| --- | --- |
| [Redisson RLock 与看门狗](redis/RLock和看门狗.md) | 可重入锁与自动续期机制 |
| [MultiLock 与 RedLock](redis/multilock和RedLock.md) | 联锁与红锁方案 |

---

## 计划 / 待补充

- C++ / CMU 15-445 数据库相关笔记
- Python LangChain、LangGraph
- Spring ThreadLocal 笔记（目前为空文件）
