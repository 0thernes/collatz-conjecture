# Verification for the 2026-12-04 evening dossier refresh (entries 5, 55, 56, 61, 62).
# Run: python3 dossier/code/refresh_verify.py
import csv, json, math

def T(n):
    return n//2 if n%2==0 else (3*n+1)//2

# 1) 449-block coalescence under T^54
st, L = 23545148970, 449
prev = list(range(st, st+L))
print("coalescence of 449-block:")
for k in range(1, 55):
    prev = [T(x) for x in prev]
    if k % 6 == 0:
        print(f"  after T^{k}: {len(set(prev))} distinct")

# 2) semiconvergent arithmetic
print("253 == 41+4*53:", 253==41+4*53)
print("401/253 == (4*84+65)/(4*53+41):", (4*84+65, 4*53+41))
print("971 == 306+665:", 971==306+665)
print("1539 == 485+1054:", 1539==485+1054)
print("12276 == 306+18*665:", 12276==306+18*665)
print("19457/12276 == (18*1054+485)/(18*665+306):", (18*1054+485, 18*665+306))

# 3) 2^k-1 survives
def survives(k, r):
    m, a = r, 0
    for j in range(1, k+1):
        if m & 1:
            m, a = (3*m+1)//2, a+1
        else:
            m //= 2
        if 3**a < 2**j:
            return False
    return True
oks = [survives(k, (1<<k)-1) for k in range(1, 25)]
print("2^k-1 survives for all k=1..24:", all(oks))

# 4) dead levels
d = json.load(open("compute/data/sieve_dp.json"))
dp = {i: int(v) for i, v in enumerate(d["surv"])}
dead = [3, 6, 9, 11, 14, 17, 19, 22]
print("dead levels double:", all(dp[k] == 2*dp[k-1] for k in dead), [(k, dp[k-1], dp[k]) for k in dead])
print("s(1..24):", [dp[k] for k in range(1, 25)])

# 5) 5x+1 cycle 13
seq = [13]
x = 13
for _ in range(20):
    x = x//2 if x%2==0 else (5*x+1)//2
    seq.append(x)
    if x == 13:
        break
print("5x+1 cycle from 13:", seq, "T-len", len(seq)-1, "odd", sum(y%2 for y in seq[:-1]), "5^3<2^7", 125<128)

# 6) comb holes at 36 bits
by = {}
for r in csv.DictReader(open("compute/data/hist_S_by_bits.csv")):
    if int(r["bits"]) == 36:
        by[int(r["S"])] = int(r["count"])
missing = [s for s in range(60, 401) if by.get(s, 0) == 0]
claimed = [65,73,76,84,92,95,103,111,114,119,122,130,138,141,149,157,160,168,176,179,187,195,198,203,206,214,222,225,233,241,244]
print("36-bit n counted:", sum(by.values()), "holes in 60..400:", len(missing), "claimed prefix ok:", claimed == missing[:len(claimed)])
