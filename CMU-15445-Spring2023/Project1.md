## Buffer Pool

### Task #1 - LRU-K Replacement Policy

#### RecordAccess

这个函数是用来记录访问记录的， 本质很简单， 当然我们希望它越快越好

- 首先，我们可以维护一个**最大大小为k的双端队列**, 最新的节点从队尾进入
- 如果队列大小小于k你就认为它无穷大
- 等于k的话队头就是我们需要的值

#### Evict

访问所有帧的队列，收集其对头
- **存在小于k的队列**， 你的最终结果只能从队列小于k的帧的队头取出
- **不存在小于k的队列**， 取队头时间最小的

### Task #2 - Buffer Pool Manager
好, 现在到 Project 1 的核心部分了. Buffer Pool 需要管理内存和磁盘的页面交换实现类似于虚拟内存的功能.

#### NewPage
调用时先从 free_list_ 查看有无空闲的 frame. 如果没有再检查 lruk, 置换出一个页面. 如果置换成功修改对应的元数据.

#### FetchPage
先检查 page_table 查看该页是否在内存中, 是则直接返回. 否则需要一个空闲页框, 获取方法同上, 然后修改元数据, 将数据从磁盘读回内存.

#### UnpinPage
对页面操作时会对页面 PIN 住, 用于防止操作时被换出. 操作结束后需要 Unpin 解锁, 同时记录本次操作有无改变页面内容, 因此需要对 is_dirty 进行 |= 操作.

#### FlushPage/FlushAllPages
对 Page 进行检查是否为脏页面, 执行写回操作.

#### DeletePage
就检查然后执行元数据清除操作, 最后将删除后空出来的页框加入到 free_list_.

#### AllocatePage
需要加一个针对该元数据的锁, 用于保持并发和互斥.


### Task #3 - Read/Write Page Guards

由于用户用完页后还得unpin， 有时候会忘记导致内存泄漏类似的， **RAII思想**封装一下管理好资管

#### PageGuard

重写一些 **移动**、 **析构**、**构造**函数， 析构的时候加一个Unpin，帮他释放一下

#### ReadGuard

封装的PageGuard让它只读， 构造时读锁， 析构时解锁

#### WriteGuard

封装的PageGuard让它可写， 构造时上写锁， 析构时解锁

#### FetchPageBasic 
通过这个函数申请一个PageGuard， 里面会帮你把改申请的资源处理好

#### FetchPageRead
#### FetchPageWrite
#### NewPageGuarded
和上面差不多，不过多赘述

