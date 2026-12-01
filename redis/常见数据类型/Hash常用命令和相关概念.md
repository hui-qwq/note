## 概念

### 存储
当存储数据量较小时， Hash内部会使用类似数组的ListPack进行存储， 这样查询是O(n)但是由于数组较小开销不算大， 数据量较大时就会使用标准的Hashtable， 内部实现是用***Hash函数进行映射 + 冲突接链表*** 的方式实现的， 其中链表过长并不会转红黑树

### 扩容
redis的Hash会维护两个HashTable， 当负载因子过高时就会进行扩容，但是Redis是单线程的， 内容过多会阻塞， 所以策略是把转移分摊到后续的增删改查之中，其中一个HashTable的内容慢慢转移到新的中去， 另外， 桶的大小一般选用2的幂次， 这样不用做花时间的取模运算

## 常用命令
### HSET
```
HSET key field value
HMSET key field1 value1 field2 value2 [...]
```

### HGET
```
HGET key field 
HMGET key field1 value1 field2 value2 [...]

HGETALL key (获取这个键的多有hash内容， 返回field1 value1 field2 value2 [...])

HKEYS (返回所有键)
HVALS (返回所有值)

HINCREBY key field Integer (让某个键自增Integer)

HSETNX key field value (field不存在就插入，否则不改变)

```

