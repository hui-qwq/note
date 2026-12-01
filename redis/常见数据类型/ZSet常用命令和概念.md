## 概念
为有序Set， 每一个member需要给他定义一个score， Zset会按照其Score进行排序
默认顺序为从小到大
当ZSet元素较少时， ZSet会使用LinkPack这种类似数组的数据结构节省内存
而当元素较多时，则会选用**字典 + 跳表**的方式进行排序

## 常见命令

```
ZADD key score member (同SET)
ZREM key member (同SET)
ZSCORE key member (获取SCORE)
ZRANK key member (获取指定元素排名)
ZCARD key (同SET)
ZCOUNT key min max （返回给定范围的所有元素）
ZRANGE key min max( 按score排序后， 返回指定排名内的元素)
ZDIFF, ZINTER, ZUNION (同SET)
ZINCREBY key increment member (让其中一个元素自增increment)
```

- 所有排名默认升序， 如果需要降序则在Z后面加一个REV
