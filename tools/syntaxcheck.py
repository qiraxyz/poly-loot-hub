import lupa, io, sys

rt = lupa.LuaRuntime()
path = sys.argv[1]
src = io.open(path, encoding="latin-1").read()
check = rt.eval("function(s) local f, e = load(s, 'chunk'); if f then return true end; return e end")
res = check(src)
if res is True:
    print("syntax ok:", path)
else:
    print("ERROR:", res)
    sys.exit(1)
