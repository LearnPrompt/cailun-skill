# 三种纸的模板

> 生成时:替换 `{{}}` 占位,删掉用不到的节,**不得增删样式规则**。
> 共同铁律:零外链、零JS、宣纸白/墨/朱砂三色、系统字体栈。

## 共用样式头(三种纸都以此开头)

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>{{标题}}</title>
<style>
  :root {
    --paper: #f8f6f1;
    --ink: #1c1c1c;
    --ink-soft: #5a5650;
    --cinnabar: #b4533a;
  }
  * { margin: 0; padding: 0; box-sizing: border-box; }
  body {
    background: var(--paper);
    color: var(--ink);
    font-family: -apple-system, "PingFang SC", "Noto Sans CJK SC", "Microsoft YaHei", sans-serif;
    line-height: 1.9;
    -webkit-font-smoothing: antialiased;
  }
</style>
</head>
```

## 章纸(长文/分析/方法论)

在共用样式 `<style>` 内追加:

```css
  main { max-width: 65ch; margin: 0 auto; padding: 64px 24px 80px; }
  h1 { font-size: 2rem; line-height: 1.4; letter-spacing: 0.02em; }
  .dateline { color: var(--ink-soft); font-size: 0.85rem; margin: 12px 0 8px; }
  h1 + .rule { width: 48px; height: 3px; background: var(--cinnabar); margin: 20px 0 40px; }
  h2 { font-size: 1.25rem; margin: 44px 0 16px; padding-left: 12px; border-left: 3px solid var(--cinnabar); }
  p { margin: 16px 0; }
  ul, ol { padding-left: 1.4em; margin: 16px 0; }
  li { margin: 8px 0; }
  blockquote { border-left: 3px solid #d8d2c6; padding: 4px 0 4px 16px; color: var(--ink-soft); margin: 20px 0; }
  strong { color: var(--cinnabar); font-weight: 600; }
  table { border-collapse: collapse; width: 100%; margin: 20px 0; font-size: 0.92rem; }
  th, td { border: 1px solid #d8d2c6; padding: 8px 12px; text-align: left; }
  th { background: #efece4; }
  footer { color: var(--ink-soft); font-size: 0.8rem; margin-top: 64px; padding-top: 16px; border-top: 1px solid #d8d2c6; }
```

```html
<body>
<main>
  <h1>{{标题}}</h1>
  <p class="dateline">{{日期}}</p>
  <div class="rule"></div>
  {{正文:h2 分节 + p/ul/blockquote/table}}
  <footer>{{标题}} · {{日期}}</footer>
</main>
</body>
</html>
```

## 方纸(单结论/金句/清单卡,3:4 竖版)

在共用样式 `<style>` 内追加:

```css
  body { display: flex; justify-content: center; align-items: center; min-height: 100vh; padding: 24px; }
  .card {
    width: min(480px, 92vw); aspect-ratio: 3 / 4;
    background: #fffdf8; border: 1px solid #e3ddd0;
    padding: 48px 40px; display: flex; flex-direction: column;
    box-shadow: 0 1px 3px rgba(28,28,28,0.08);
  }
  .kicker { color: var(--cinnabar); font-size: 0.85rem; letter-spacing: 0.2em; }
  h1 { font-size: 1.7rem; line-height: 1.5; margin: 20px 0; }
  .body { color: var(--ink-soft); font-size: 1rem; flex: 1; }
  .body li { margin: 10px 0; list-style: none; padding-left: 1.2em; text-indent: -1.2em; }
  .body li::before { content: "— "; color: var(--cinnabar); }
  footer { font-size: 0.75rem; color: var(--ink-soft); border-top: 1px solid #e3ddd0; padding-top: 14px; }
```

```html
<body>
<div class="card">
  <div class="kicker">{{眉题,如 今日结论}}</div>
  <h1>{{核心一句话}}</h1>
  <div class="body"><ul>{{2-5 条要点,可省}}</ul></div>
  <footer>{{署名/主题}} · {{日期}}</footer>
</div>
</body>
</html>
```

## 对纸(A/B 对比、前后对照)

在共用样式 `<style>` 内追加:

```css
  main { max-width: 880px; margin: 0 auto; padding: 56px 24px 72px; }
  h1 { font-size: 1.7rem; text-align: center; margin-bottom: 40px; }
  .duel { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
  @media (max-width: 560px) { .duel { grid-template-columns: 1fr; } }
  .col { background: #fffdf8; border: 1px solid #e3ddd0; }
  .col header { padding: 14px 20px; font-weight: 600; color: #fffdf8; }
  .col:first-child header { background: var(--ink); }
  .col:last-child header { background: var(--cinnabar); }
  .col ul { padding: 18px 20px 18px 2.4em; }
  .col li { margin: 10px 0; }
  .verdict { margin-top: 28px; background: #efece4; border-left: 3px solid var(--cinnabar); padding: 16px 20px; }
  footer { text-align: center; color: var(--ink-soft); font-size: 0.8rem; margin-top: 48px; }
```

```html
<body>
<main>
  <h1>{{对比主题}}</h1>
  <div class="duel">
    <div class="col"><header>{{方案A}}</header><ul>{{要点}}</ul></div>
    <div class="col"><header>{{方案B}}</header><ul>{{要点}}</ul></div>
  </div>
  <div class="verdict"><strong>结论:</strong>{{一句话裁决,来自对话,不得新编}}</div>
  <footer>{{对比主题}} · {{日期}}</footer>
</main>
</body>
</html>
```
