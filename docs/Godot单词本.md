# Godot 单词本

2026-12-18 · 机器人移动 · [回到学习笔记](Godot学习笔记.md) · [对照玩家脚本](../scenes/player.gd)

## 先读懂脚本里的名字

朗读时可以略过下划线、点号和括号。像 `CharacterBody` 这样连写的词，读到大写 B 时分开。`2D` 读作 **two dee**，`Vector2` 末尾只读 **two**。

| 代码里看到的名字 | 分开读 | 在机器人身上的作用 |
| --- | --- | --- |
| `extends CharacterBody2D` | extends · character · body · two dee | 继承二维角色的移动能力 |
| `_physics_process(_delta)` | physics · process · delta | 每次物理更新时，由引擎调用 |
| `velocity` | velocity | 同时表示移动方向和快慢 |
| `SPEED` | speed | 最高速度，按一个单词读 |
| `Input.get_vector()` | input · get · vector | 读取四个方向，得到移动向量 |
| `move_and_slide()` | move · and · slide | 移动，遇到障碍时可以沿表面滑动 |
| `CollisionShape2D` | collision · shape · two dee | 给机器人提供碰撞形状 |
| `Sprite2D` | sprite · two dee | 显示机器人贴图 |

## 单词怎么读

点击英文单词，打开剑桥词典的发音页。点 **US（美式）** 旁的喇叭听读音。音标中的 `ˈ` 标在重读音节前面。例如 velocity 的重音落在第二个音节。

### 运动与物理

| 单词 · 点击听发音 | 美式音标 | 记忆提示 |
| --- | --- | --- |
| [velocity](https://dictionary.cambridge.org/pronunciation/english/velocity) | /vəˈlɑː.sə.t̬i/ | 速度向量，包含方向 |
| [speed](https://dictionary.cambridge.org/pronunciation/english/speed) | /spiːd/ | 速率，只表示快慢 |
| [vector](https://dictionary.cambridge.org/pronunciation/english/vector) | /ˈvek.tɚ/ | 向量，二维向量有 X 和 Y 两个分量 |
| [physics](https://dictionary.cambridge.org/pronunciation/english/physics) | /ˈfɪz.ɪks/ | 物理，开头的 ph 发 /f/ 音 |
| [process](https://dictionary.cambridge.org/pronunciation/english/process) | /ˈprɑː.ses/ | 处理，物理更新时执行的逻辑 |
| [delta](https://dictionary.cambridge.org/pronunciation/english/delta) | /ˈdel.t̬ə/ | 变化量，这里指一次更新对应的秒数 |
| [frame](https://dictionary.cambridge.org/pronunciation/english/frame) | /freɪm/ | 帧，画面更新一次就是一帧 |
| [move](https://dictionary.cambridge.org/pronunciation/english/move) | /muːv/ | 移动 |
| [slide](https://dictionary.cambridge.org/pronunciation/english/slide) | /slaɪd/ | 滑动，例如沿墙走 |
| [length](https://dictionary.cambridge.org/pronunciation/english/length) | /leŋθ/ | 长度，速度向量的长度表示快慢 |
| [limit](https://dictionary.cambridge.org/pronunciation/english/limit) | /ˈlɪm.ɪt/ | 限制，例如限制最高速度 |
| [normalize](https://dictionary.cambridge.org/pronunciation/english/normalize) | /ˈnɔːr.mə.laɪz/ | 归一化，把非零向量的长度变为 1 |

### 按键与摇杆

| 单词 · 点击听发音 | 美式音标 | 记忆提示 |
| --- | --- | --- |
| [input](https://dictionary.cambridge.org/pronunciation/english/input) | /ˈɪn.pʊt/ | 输入，例如键盘或手柄输入 |
| [action](https://dictionary.cambridge.org/pronunciation/english/action) | /ˈæk.ʃən/ | 动作，例如向上移动 |
| [event](https://dictionary.cambridge.org/pronunciation/english/event) | /ɪˈvent/ | 事件，例如按下 W 的那一刻 |
| [press](https://dictionary.cambridge.org/pronunciation/english/press) | /pres/ | 按下，pressed 读 /prest/ |
| [axis](https://dictionary.cambridge.org/pronunciation/english/axis) | /ˈæk.sɪs/ | 轴，例如摇杆的水平轴 |
| [dead](https://dictionary.cambridge.org/pronunciation/english/dead) [zone](https://dictionary.cambridge.org/pronunciation/english/zone) | /ded zoʊn/ | 死区，忽略摇杆中心附近的微小偏移 |
| [strength](https://dictionary.cambridge.org/pronunciation/english/strength) | /streŋθ/ | 强度，例如摇杆推了多远 |

### 节点与继承

| 单词 · 点击听发音 | 美式音标 | 记忆提示 |
| --- | --- | --- |
| [node](https://dictionary.cambridge.org/pronunciation/english/node) | /noʊd/ | 节点，例如场景树里的 Player |
| [character](https://dictionary.cambridge.org/pronunciation/english/character) | /ˈker.ək.tɚ/ | 游戏角色，开头的 ch 发 /k/ 音 |
| [body](https://dictionary.cambridge.org/pronunciation/english/body) | /ˈbɑː.di/ | 物体，物理引擎用它处理运动和碰撞 |
| [collision](https://dictionary.cambridge.org/pronunciation/english/collision) | /kəˈlɪʒ.ən/ | 碰撞，例如机器人撞墙 |
| [shape](https://dictionary.cambridge.org/pronunciation/english/shape) | /ʃeɪp/ | 形状，例如矩形碰撞框 |
| [sprite](https://dictionary.cambridge.org/pronunciation/english/sprite) | /spraɪt/ | 精灵，用来显示贴图 |
| [extend](https://dictionary.cambridge.org/pronunciation/english/extend) | /ɪkˈstend/ | 扩展，extends 读 /ɪkˈstendz/ |
| [inheritance](https://dictionary.cambridge.org/pronunciation/english/inheritance) | /ɪnˈher.ɪ.təns/ | 继承，子类可以使用父类提供的能力 |
| [override](https://dictionary.cambridge.org/pronunciation/english/override) | /ˌoʊ.vɚˈraɪd/ | 重写，子类实现已有方法 |
| [overload](https://dictionary.cambridge.org/pronunciation/english/overload) | /ˌoʊ.vɚˈloʊd/ | 重载，Java 中同名方法使用不同的参数列表 |

## 其他函数和常量

| 名字 | 分开读 | 中文意思 |
| --- | --- | --- |
| `Input.is_action_pressed()` | input · is · action · pressed | 动作现在还按着吗？ |
| `Input.is_action_just_pressed()` | input · is · action · just · pressed | 刚刚按下了吗？ |
| `Input.is_action_just_released()` | input · is · action · just · released | 刚刚松开了吗？ |
| `Input.get_action_strength()` | input · get · action · strength | 读取动作强度 |
| `Vector2.ZERO` | vector · two · zero | 零向量常量 |
| `length()` | length | 求向量长度 |
| `limit_length()` | limit · length | 限制向量长度 |
| `normalized()` | normalized | 返回归一化后的向量 |
| `_process()` | process | 每个渲染帧调用一次 |
