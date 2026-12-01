## 概念

1. 如果字符串内容是一个能用 long 表示的整数，Redis 会直接把数值存在对象指针里，不额外分配 SDS 内存，最省空间
2. embstr（短字符串，嵌入式 SDS）
当字符串长度不超过 44 字节（Redis 3.2 后的硬编码上限）时使用。它的特点是：redisObject 和它内部的 SDS 结构分配在同一块连续内存里，只调用一次内存分配函数。好处是创建/销毁更快、CPU 缓存更友好。但它是只读的——任何修改操作（如 APPEND）都会先把它转成 raw 再执行。
3. raw（长字符串，普通 SDS）
超过 44 字节的字符串走这个编码。redisObject 和 SDS 是分开两次分配的两块内存。它支持修改，是 String 最“通用”的形态

### 底层的 SDS 是什么
不管是 embstr 还是 raw，实际存字符串的都是 SDS（Simple Dynamic String，简单动态字符串）。Redis 没有直接用 C 语言的字符串，核心原因有几个：

- O(1) 获取长度：SDS 头部记录了 len，不用像 C 字符串那样遍历到 \0。

- 二进制安全：SDS 靠 len 判断结尾，而不是 \0，所以可以存图片、音频等含空字节的数据。

- 防缓冲区溢出：修改前会检查剩余空间，不够就自动扩容。

- 空间预分配与惰性释放：扩容时多给一些空间，缩短时不立刻归还，减少内存重分配次数。

## 常用命令

### SET
```
SET key value (插入/修改 键值对)

MSET key1 value1 key2 value2 ... (多组插入/修改)
SETNX key value (如果不存在就插入，否在不修改)
SETNX也可以 set key value nx (其实是组合命令)

SETEX key time value (插入/修改key并设置持续时间)
也可以 set key value ex time
```

### GET
```
GET key (获取键对应的值)
MGET key1 key2 ...(多组查询)
```

### EXPIRE / TTL
```
EXPIRE key time (给对应键设置一个持续时间)
时间到后删除
TTL key (查询此键剩余时间， 如果返回-1代表持续时间永久，-2代表已经被删除)
```



