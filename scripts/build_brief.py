"""离线生成跨部门简报，只选取明确批准的聚合字段。"""
import argparse
import json
from html import escape
from pathlib import Path


def text(obj, key):
    value = obj.get(key)
    if not isinstance(value, str) or not value.strip():
        raise ValueError(f"缺少文字字段 {key}")
    return escape(value.strip())


def render(data):
    if data.get("approved") is not True:
        raise ValueError("先审核标题、范围、汇总数字和分享条目")
    title, scope = text(data, "title"), text(data, "scope")
    sample = data.get("sample", {})
    counts = [sample.get(k) for k in ("invited", "consented", "reached", "valid")]
    if any(type(n) is not int or n < 0 for n in counts) or counts != sorted(counts, reverse=True):
        raise ValueError("本样例按先征意愿再回访，同一组去重人数应满足 邀请 ≥ 同意 ≥ 接通 ≥ 有效")
    cards = []
    for item in data.get("findings", []):
        if item.get("share") is not True:
            continue
        kind = item.get("kind")
        if kind not in ("样本观察", "待验证假设", "已核实事实"):
            raise ValueError("请区分样本观察、待验证假设和已核实事实")
        cards.append(f"""<article><small>{kind}</small>
<h2>{text(item, 'finding')}</h2><p>{text(item, 'basis')}</p>
<p><b>{text(item, 'owner')}</b> · {text(item, 'action')}</p>
<footer>怎么验收　{text(item, 'check')}</footer></article>""")
    if not cards:
        raise ValueError("没有经审核分享的条目")
    stats = ''.join(f'<div>{label}<strong>{n}</strong></div>'
                    for label, n in zip(('邀请','同意','接通','有效'), counts))
    return f"""<!doctype html><html lang="zh-CN"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'">
<title>{title}</title><style>
body{{max-width:800px;margin:4vh auto;padding:0 5vw;font:16px/1.65 system-ui;color:#191d24;overflow-wrap:anywhere}}
section{{display:grid;grid-template-columns:repeat(4,1fr);background:#eef7f8;text-align:center;padding:16px 0}}
strong{{display:block;font-size:24px}} small,strong,b{{color:#166269;font-weight:650}}
article{{border-top:1px solid #ddd;padding:18px 0;break-inside:avoid}}
h2{{font-size:20px;margin:.3em 0}}h1{{font-size:clamp(23px,4vw,32px)}}
footer{{border-left:3px solid #e64d6a;padding-left:12px}}p{{color:#454f59}}
</style></head><body><h1>{title}</h1><p>{scope}</p><section>{stats}</section>
<p>按同组客户去重，单位为人。自愿回访样本仅描述受访者，不能直接推算全体客户。</p>
{''.join(cards)}</body></html>"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    page = render(json.loads(args.input.read_text(encoding="utf-8-sig")))
    with args.output.open("x", encoding="utf-8") as out:
        out.write(page)
