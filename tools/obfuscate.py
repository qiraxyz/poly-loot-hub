#!/usr/bin/env python3
"""
arveliohub build-time obfuscator.

Layers applied to every dist output (default 2 passes):
  1. LZSS compression of the Lua source.
  2. Rolling-key stream encryption (RC4-style KSA/PRGA with modular addition).
  3. Base64 transport encoding, split into shuffled chunks.
  4. Integrity checksum check at runtime.
  5. Loader stub with randomized identifiers and junk arithmetic, using
     `loadstring`/`load` so it works in Roblox executors and Luau loadstring.

All generated Lua is standard Lua 5.1/Luau-compatible (no bitwise operators,
no goto, no Luau-only syntax), so it also compiles under Lua 5.5 for static
verification.
"""

import base64
import hashlib
import math
import random
import string
from collections import deque

DEFAULT_LAYERS = 2
B64_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
LUA_KEYWORDS = {
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function",
    "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return",
    "then", "true", "until", "while",
}

# ---------------------------------------------------------------------------
# LZSS compression / decompression (window 4095, match length 3..18)
# ---------------------------------------------------------------------------

def lzss_compress(data: bytes) -> bytes:
    n = len(data)
    out = bytearray()
    table = {}

    def add(pos):
        if pos + 2 < n:
            key = data[pos:pos + 3]
            dq = table.get(key)
            if dq is None:
                dq = deque(maxlen=16)
                table[key] = dq
            dq.append(pos)

    i = 0
    while i < n:
        flagpos = len(out)
        out.append(0)
        flag = 0
        for bit in range(8):
            if i >= n:
                break
            best_len = 0
            best_pos = 0
            if i + 2 < n:
                dq = table.get(data[i:i + 3])
                if dq:
                    maxlen = min(18, n - i)
                    for p in reversed(dq):
                        if i - p > 4095:
                            break
                        l = 0
                        while l < maxlen and data[p + l] == data[i + l]:
                            l += 1
                        if l > best_len:
                            best_len = l
                            best_pos = p
                            if l == maxlen:
                                break
            if best_len >= 3:
                flag |= (1 << bit)
                dist = i - best_pos
                out.append((dist >> 4) & 0xFF)
                out.append(((dist & 15) << 4) | (best_len - 3))
                for k in range(best_len):
                    add(i + k)
                i += best_len
            else:
                out.append(data[i])
                add(i)
                i += 1
        out[flagpos] = flag
    return bytes(out)


def lzss_decompress(data: bytes) -> bytes:
    out = bytearray()
    p = 0
    n = len(data)
    while p < n:
        flag = data[p]
        p += 1
        for _ in range(8):
            if p >= n:
                break
            if flag & 1:
                b1 = data[p]
                b2 = data[p + 1]
                p += 2
                dist = b1 * 16 + (b2 >> 4)
                length = (b2 & 15) + 3
                for _ in range(length):
                    out.append(out[-dist])
            else:
                out.append(data[p])
                p += 1
            flag >>= 1
    return bytes(out)


# ---------------------------------------------------------------------------
# Stream cipher (modular addition variant of RC4 PRGA; no bitwise ops needed)
# ---------------------------------------------------------------------------

def stream_crypt(data: bytes, key: bytes, encrypt: bool) -> bytes:
    s = list(range(256))
    j = 0
    kl = len(key)
    for i in range(256):
        j = (j + s[i] + key[i % kl]) & 255
        s[i], s[j] = s[j], s[i]
    out = bytearray(len(data))
    i1 = 0
    j1 = 0
    for idx, c in enumerate(data):
        i1 = (i1 + 1) & 255
        j1 = (j1 + s[i1]) & 255
        s[i1], s[j1] = s[j1], s[i1]
        k = s[(s[i1] + s[j1]) & 255]
        out[idx] = (c + k) & 255 if encrypt else (c - k) & 255
    return bytes(out)


def integrity_hash(data: bytes) -> int:
    h = 2166136261
    for b in data:
        h = (h * 131 + b) & 0xFFFFFFFF
    return h


# ---------------------------------------------------------------------------
# Wrapper generation
# ---------------------------------------------------------------------------

def rand_name(rng, used):
    while True:
        first = rng.choice(string.ascii_lowercase)
        rest = "".join(rng.choice(string.ascii_lowercase + string.digits) for _ in range(rng.randint(5, 9)))
        name = "_" + first + rest
        if name not in used and name not in LUA_KEYWORDS:
            used.add(name)
            return name


def chunk_string(text, rng, min_size=150, max_size=320):
    chunks = []
    i = 0
    n = len(text)
    while i < n:
        size = rng.randint(min_size, max_size)
        chunks.append(text[i:i + size])
        i += size
    return chunks


WRAPPER_TEMPLATE = r'''local $C$={
$CHUNKS$
}
local $K1$="$KEY1$"
local $K2$="$KEY2$"
local $E$=$HASH$
local $I$=$JSEED$
for $J$=1,$JITER$ do
$I$=($I$*$JMUL$+$J$)%$JMOD$
end
if $I$<0 then error("$ERR1$",0) end
local function $B64$(s)
local m={}
local a="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
for i=1,64 do m[string.byte(a,i)]=i-1 end
local o={}
local n=0
for i=1,#s,4 do
local x1,x2,x3,x4=string.byte(s,i,i+3)
local a1=m[x1] or 0
local b1=m[x2] or 0
local c1=m[x3] or 0
local d1=m[x4] or 0
n=n+1
o[n]=string.char(a1*4+math.floor(b1/16))
if x3~=61 then n=n+1 o[n]=string.char((b1%16)*16+math.floor(c1/4)) end
if x4~=61 then n=n+1 o[n]=string.char((c1%4)*64+d1) end
end
return table.concat(o)
end
local function $DEC$(data,key)
local S={}
for i=0,255 do S[i]=i end
local j=0
local kl=#key
for i=0,255 do
j=(j+S[i]+string.byte(key,(i%kl)+1))%256
local t=S[i] S[i]=S[j] S[j]=t
end
local o={}
local i1,j1=0,0
local h=2166136261
for n=1,#data do
local c=string.byte(data,n)
h=(h*131+c)%4294967296
i1=(i1+1)%256
j1=(j1+S[i1])%256
local t=S[i1] S[i1]=S[j1] S[j1]=t
local k=S[(S[i1]+S[j1])%256]
o[n]=string.char((c-k)%256)
end
return table.concat(o),h
end
local function $UNP$(data)
local o={}
local p=1
local n=#data
while p<=n do
local flag=string.byte(data,p)
p=p+1
for bit=0,7 do
if p>n then break end
if flag%2==1 then
local b1=string.byte(data,p)
local b2=string.byte(data,p+1)
p=p+2
local dist=b1*16+math.floor(b2/16)
local len=(b2%16)+3
for k=1,len do o[#o+1]=o[#o+1-dist] end
else
o[#o+1]=string.char(string.byte(data,p))
p=p+1
end
flag=math.floor(flag/2)
end
end
return table.concat(o)
end
local function $MAIN$(...)
local $T1$={}
for $X$=#$C$,1,-1 do $T1$[#$T1$+1]=$C$[$X$] end
local $DATA$=$B64$(table.concat($T1$))
local $KEYB$=$K1$..$K2$
local $RAW$,$H$=$DEC$($DATA$,$B64$($KEYB$))
if $H$~=$E$ then error("$ERR1$",0) end
local $SRC$=$UNP$($RAW$)
local $LD$=loadstring
if type($LD$)~="function" then $LD$=load end
if type($LD$)~="function" then error("$ERR2$",0) end
local $FN$,$ER$=$LD$($SRC$,"=arveliohub")
if not $FN$ then error($ER$ or "$ERR2$",0) end
return $FN$(...)
end
return $MAIN$(...)
'''


def wrap_once(plain: bytes, rng: random.Random) -> str:
    packed = lzss_compress(plain)
    key = bytes(rng.randrange(256) for _ in range(24))
    cipher = stream_crypt(packed, key, encrypt=True)
    checksum = integrity_hash(cipher)
    cipher_b64 = base64.b64encode(cipher).decode("ascii")
    key_b64 = base64.b64encode(key).decode("ascii")

    cut = rng.randint(4, max(4, len(key_b64) - 4))
    key1, key2 = key_b64[:cut], key_b64[cut:]

    chunks = chunk_string(cipher_b64, rng)
    chunks.reverse()
    chunk_lines = "\n".join('"%s",' % c for c in chunks)

    used = set()
    names = {
        "C": rand_name(rng, used),
        "K1": rand_name(rng, used),
        "K2": rand_name(rng, used),
        "E": rand_name(rng, used),
        "I": rand_name(rng, used),
        "J": rand_name(rng, used),
        "B64": rand_name(rng, used),
        "DEC": rand_name(rng, used),
        "UNP": rand_name(rng, used),
        "MAIN": rand_name(rng, used),
        "T1": rand_name(rng, used),
        "X": rand_name(rng, used),
        "DATA": rand_name(rng, used),
        "KEYB": rand_name(rng, used),
        "RAW": rand_name(rng, used),
        "H": rand_name(rng, used),
        "SRC": rand_name(rng, used),
        "LD": rand_name(rng, used),
        "FN": rand_name(rng, used),
        "ER": rand_name(rng, used),
    }

    err1 = "c" + hashlib.sha256(cipher).hexdigest()[:12]
    err2 = "l" + hashlib.sha256(packed).hexdigest()[:12]

    values = {
        "C": names["C"],
        "CHUNKS": chunk_lines,
        "K1": names["K1"],
        "KEY1": key1,
        "K2": names["K2"],
        "KEY2": key2,
        "E": names["E"],
        "HASH": str(checksum),
        "I": names["I"],
        "J": names["J"],
        "JSEED": str(rng.randint(1, 60000)),
        "JITER": str(rng.randint(1, 9)),
        "JMUL": str(rng.choice([3, 5, 7, 11, 13, 17, 19])),
        "JMOD": str(rng.choice([65521, 65519, 65537])),
        "B64": names["B64"],
        "DEC": names["DEC"],
        "UNP": names["UNP"],
        "MAIN": names["MAIN"],
        "T1": names["T1"],
        "X": names["X"],
        "DATA": names["DATA"],
        "KEYB": names["KEYB"],
        "RAW": names["RAW"],
        "H": names["H"],
        "SRC": names["SRC"],
        "LD": names["LD"],
        "FN": names["FN"],
        "ER": names["ER"],
        "ERR1": err1,
        "ERR2": err2,
    }

    result = WRAPPER_TEMPLATE
    # Replace longer keys first so $K1$ cannot match inside another token.
    for key_name in sorted(values.keys(), key=len, reverse=True):
        result = result.replace("$" + key_name + "$", values[key_name])
    return result


def obfuscate_lua(source: str, layers: int = DEFAULT_LAYERS) -> str:
    """Obfuscate a latin-1 Lua source string with the requested wrapper layers."""
    current = source.encode("latin-1")
    for layer in range(layers):
        digest = hashlib.sha256(b"arveliohub-obf|" + str(layer).encode("ascii") + b"|" + current).digest()
        rng = random.Random(int.from_bytes(digest, "big"))
        wrapped = wrap_once(current, rng)
        current = wrapped.encode("latin-1")
    return current.decode("latin-1")


if __name__ == "__main__":
    import sys

    if len(sys.argv) < 2:
        print("usage: python tools/obfuscate.py <file.lua> [layers]")
        sys.exit(2)
    path = sys.argv[1]
    layer_count = int(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_LAYERS
    with open(path, "r", encoding="latin-1") as handle:
        text = handle.read()
    out = obfuscate_lua(text, layer_count)
    sys.stdout.write(out)
