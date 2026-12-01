## 概念

### 1. intset（整数集合）
如果 Set 里全部是整数，并且数量不超过 512 个（默认），Redis 就用 intset。它是一块连续内存，把整数按从小到大有序排列，查找时可以用二分法，非常省内存且高效。注意：只要元素全是整数，哪怕 Set 很小，也优先用 intset，而不是 listpack。

### 2. listpack（紧凑列表）
这是 Redis 7.2 新增的 Set 编码。如果 Set 里包含非整数元素（比如字符串），但元素数量少（默认 ≤128）且每个值都不大（默认 ≤64 字节），Redis 就用 listpack 来存。它把元素紧凑地塞在一块连续内存里，省去了哈希表的指针开销，目的是在“小集合”场景下尽量省内存。

### 3. hashtable（哈希表）
一旦 Set 不满足上面两个条件——比如元素数量太多、或者值太大——就会转换成标准的哈希表（和 Hash 类型底层用的是同一种 dict 结构）。这时查找是 O(1)，但内存开销会明显增加。

## 相关命令

### 对于单个集合的操作
```
SADD key member ... (像set 添加一个(数个)元素)
SREM key member ... (移除set中的指定元素)
SCARD key (返回set中的元素个数)
SISMEMBER key member (判断一个元素是否在集合中)
SMEMBERS (获取set中的所有元素) 
```

### 对于多个集合的操作
```
SINTER key1 key2 ... (key1和key2的交集)
SINTER key1 key2 ... (求key1与key2的差集)
SUNION key1 key2 ... (求key1和key2的并集)
```



