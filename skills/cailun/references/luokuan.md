# 落款规范

> 落款 = 小字 + 印章,横排右对齐。有配置才落款,没配置完全不落——**绝不代拟名号,绝不问用户要名号**(问了就破坏"3 秒出纸")。

## 用户配置文件

路径固定:`~/.config/cailun/luokuan.md`,YAML frontmatter:

```yaml
---
minghao: 卡尔的AI沃茨          # 名号,必填——落款小字的主体
yinwen: 沃茨                   # 印文,可选——印章上的字;缺省取名号末二字
xiaozi: 公众号「卡尔的AI沃茨」  # 小字,可选——名号旁的补充,如公众号名/主页
---
```

- 造纸前读一次此文件:**存在且 `minghao` 非空 → 按本规范钤印;不存在 → 完全不落款,纸与无落款版本零差异,也不要提示用户去配置**;
- `yinwen` 缺省时取 `minghao` 末二字(如"卡尔的AI沃茨"→"沃茨";名号不足二字就用全名);
- 落款上的每个字必须与配置一致,不得增删改——这是"字是真的"在落款上的延伸。

## 印章规范

纯 SVG 文字印,方寸约 44×44px,圆角 2px 方框,零外链零 JS。印字走系统衬线栈求笔画感:

```
font-family: "Songti SC", "STSong", serif
```

二式可选,**默认白文**:

| 式 | 底 | 框与字 | SVG 要点 |
|---|---|---|---|
| **白文**(默认) | 朱砂 `#b4533a` | 纸色 `#f8f6f1` 字 | `<rect>` 填朱砂 + 纸色 `<text>` |
| **朱文** | 白底 `#f8f6f1` | 朱砂描边 + 朱砂字 | `<rect>` 纸底朱砂描边 + 朱砂 `<text>` |

印字排布:

- **两字**:田字对角排布(左上、右下各一字),或竖排一列;
- **四字**:田字格,右上→右下→左上→左下(传统印序:右列先读);
- 字号按字数缩放,保证方寸内留边 ≥4px。

两字白文印参考(田字对角):

```html
<svg class="luokuan-seal" width="44" height="44" viewBox="0 0 44 44" aria-hidden="true">
  <rect x="1" y="1" width="42" height="42" rx="2" fill="#b4533a"/>
  <text x="13" y="19" text-anchor="middle" dominant-baseline="central"
        font-family="Songti SC, STSong, serif" font-size="15" font-weight="700"
        fill="#f8f6f1">{{印文第一字}}</text>
  <text x="31" y="33" text-anchor="middle" dominant-baseline="central"
        font-family="Songti SC, STSong, serif" font-size="15" font-weight="700"
        fill="#f8f6f1">{{印文第二字}}</text>
</svg>
```

朱文只换两处:`<rect>` 改 `fill="#f8f6f1" stroke="#b4533a" stroke-width="1.5"`,`<text>` 的 `fill` 改 `#b4533a`。

## 落款构成

```
[小字块]  [印章]      ← 横排,右对齐,间距 8px,垂直居中对齐
```

- **小字块**:名号 + 可选小字(xiaozi)+ 日期,可一行或两行;字号 `0.75em`,颜色 `#8a8a85`,行高 1.6,右对齐;
- **印章**:上表 SVG,紧贴小字块右侧;
- 参考结构:

```html
<div class="luokuan" style="display:flex; justify-content:flex-end; align-items:center; gap:8px;">
  <div style="font-size:0.75em; color:#8a8a85; line-height:1.6; text-align:right;">
    {{minghao}}{{有 xiaozi 时:<br>xiaozi}}<br>{{日期}}
  </div>
  {{印章 SVG}}
</div>
```

- 与纸原有页脚不冲突:落款是**加在**锚位上的独立块,原页脚照旧;信息与页脚重复时(如日期)以不啰嗦为先,落款小字可省日期。

## 七种纸的落款锚位

| 纸 | 锚位 | 要点 |
|---|---|---|
| **章纸** | 正文末右下(footer 之前) | 独立一块,右对齐,与正文留 32px 上距 |
| **方纸** | 卡片右下角内 | 放 footer 行内右端或 footer 上方右侧,不出卡片边框 |
| **对纸** | 底部居中分栏线下 | 在 footer 区域,整体居中→落款块右对齐于 main 宽度内 |
| **招纸** | 右下角 | 压在色衣上,**印章用纸色系**(白文式的底改用纸色 `#f8f6f1`、字用朱砂,保证在色底上显形);小字色加深到 `#5a5650` 保对比 |
| **流纸** | 引文落款行(`.attribution`)右侧 | 印章缩到 32×32px 内联在出处行右侧,小字并入出处行,不另起块 |
| **据纸** | "印讫"章下方 | 据纸已有印讫章,**不再加第二枚印**,只在章下加一行小字(名号 · 日期),等宽字体随据纸 |
| **签纸** | 底部穗上方 | "藏"印上方加**竖排**小字(writing-mode: vertical-rl,名号,字号 0.65rem)+ 印章缩至 36×36px 置于"藏"印位置逻辑之上;不挤破 240px 窄幅 |

锚位铁律:落款**不遮正文、不破幅面比例、不引入第四色**(朱砂与纸色本就是纸的颜色,小字灰 `#8a8a85` 属墨的浅调)。
