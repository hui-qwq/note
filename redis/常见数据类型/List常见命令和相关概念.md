## 概念

### 内部实现
Redis的List 使用的是QuckList数据结构， 这是一种链表和数组结合的数据结构， 外部链表维护一个标准的双向链表， 内部节点则由ListPack组成， ListPack是一个类似数组的形式， 头部存储整个节点的大小， 数组的每一位存储自身大小和数据类型， 同时每个ListPack包含prev和next的节点位置。

## 常用命令

### PUSH
```
LPUSH key value1 value2 value3 ... (从链表左边push, value1 第一个被push)
RPUSH key value1 value2 value3 ...(从链表右边push, value1第一个被push)
```

### POP
```
LPOP key (弹出并获得最左边的元素，没有返回nil)
RPOP key (弹出并获得最右边的元素, 没有返回nil)

BLPOP key timeout (阻塞等待获取弹出，超时返回nil)
BRPOP key timeout (阻塞等待获取弹出，超时返回nil)
```

BLPOP 阻塞的是连接， Redis服务器是单线程，如果发现用户需要阻塞等待，则会选择把这个用户挂到对应key的等待列表中， 立刻返回继续处理其他事物 

### RANGE
索引从1开始
```
LRANGE key L R (返回范围内的所有值)

```


