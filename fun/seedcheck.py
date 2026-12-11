#!/usr/bin/env python3
"""Was this person's chat history generated with a fixed seed?

Usage: python3 fun/seedcheck.py chats/_chat.txt
(WhatsApp: group > Export chat > Without media. Keep the file in chats/, which is git-ignored.)

A real random source never repeats itself and does not compress. A fixed seed gives the same
output every run. So per person this reports:
  repeat   share of their messages they had already sent word for word
  seen     share of their word pairs they had already used
  zip      compressed size / raw size of everything they wrote (lower = more predictable)
  seed     their most replayed message
"""
import re, sys, zlib
from collections import Counter, defaultdict

LINE = re.compile(r"^‎?\[?(\d{1,4}[/.-]\d{1,2}[/.-]\d{1,4}),? [^\]-]+?(?:\]| -) ([^:]+): (.*)$")
SKIP = ("omitted", "This message was deleted", "You deleted this message")

def norm(s):
    return re.sub(r"[^\w\s]", "", s.lower()).strip()

def main(path):
    msgs = defaultdict(list)
    who = None
    for raw in open(path, encoding="utf-8", errors="replace"):
        m = LINE.match(raw.rstrip("\n"))
        if m:
            who, text = m.group(2).strip(), m.group(3)
            if not any(s in text for s in SKIP):
                msgs[who].append(text)
        elif who and msgs[who]:
            msgs[who][-1] += " " + raw.strip()          # continuation line
    rows = []
    for name, ms in msgs.items():
        if len(ms) < 30:
            continue
        seen_msg, seen_pair, rep, pairs, hit = Counter(), set(), 0, 0, 0
        for t in map(norm, ms):
            if len(t.split()) >= 2 and seen_msg[t]:
                rep += 1
            seen_msg[t] += 1
            w = t.split()
            for p in zip(w, w[1:]):
                pairs += 1
                hit += p in seen_pair
                seen_pair.add(p)
        blob = "\n".join(ms).encode()
        top = max((kv for kv in seen_msg.items() if len(kv[0].split()) >= 2),
                  key=lambda kv: kv[1], default=("", 0))
        rows.append((rep / len(ms), name, len(ms), hit / max(pairs, 1),
                     len(zlib.compress(blob, 9)) / max(len(blob), 1), top))
    print(f"{'who':<18}{'msgs':>6}{'repeat':>8}{'seen':>7}{'zip':>6}  seed (most replayed message)")
    for rep, name, n, seen, z, (t, c) in sorted(rows, reverse=True):
        print(f"{name[:17]:<18}{n:>6}{rep:>8.1%}{seen:>7.1%}{z:>6.2f}  x{c} \"{t[:50]}\"")
    if rows:
        print(f"\nVerdict: {max(rows)[1]} is running with set.seed(42).")

if __name__ == "__main__":
    main(sys.argv[1])
