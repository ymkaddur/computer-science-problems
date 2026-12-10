"""Symbolic critical-horizon certificates, with optional bounded expansion.
The mathematical cover/avoidance theorems certify the recipe inductively.
Default mode does not expand sets or enumerate candidate prefixes.
"""
from pathlib import Path
import argparse, json

def predecessor(m,a,b):
    n=max(a,(m+5)//4)
    assert a<=n<=b and 3*n-1<=m<=4*n-2
    return n

SEEDS={16,17,18,45,46,130,131,132,133}
def recipe(m):
    if m in SEEDS:return {"m":m,"kind":"checked_leaf"}
    if 381<=m<=494:
        L=m-122
        assert 259<=L<=372
        return {"m":m,"kind":"asymmetric","shift":L,
                "low":{"m":130,"kind":"checked_leaf"},
                "high_digits":[1,3,9,27,81]}
    if 47<=m<=70:n=predecessor(m,16,18)
    elif 134<=m<=278:n=predecessor(m,45,70)
    elif 495<=m<=1110:n=predecessor(m,130,278)
    elif 1142<=m<=4438:n=predecessor(m,381,1110)
    elif m>4438:n=predecessor(m,1142,m-1)
    else:raise ValueError("This length is outside the constructive ranges.")
    return {"m":m,"kind":"equal","shift":m-n,"low":recipe(n)}

def materialize(tree,seeds):
    m=tree["m"];kind=tree["kind"]
    if kind=="checked_leaf":
        d=seeds[m]
        return d["C"],d["T"]
    C,T=materialize(tree["low"],seeds)
    L=tree["shift"]
    if kind=="asymmetric":
        D=[0]
        for w in tree["high_digits"]:D+= [x+w for x in D]
    else:D=C
    high=[L+x for x in D]
    # The blocks are separated, so no sort, deduplication or search.
    return C+high,T+high

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("m",type=int)
    parser.add_argument("--materialize",action="store_true")
    parser.add_argument("--seeds",type=Path)
    args=parser.parse_args()
    t=recipe(args.m)
    if not args.materialize:
        print(json.dumps(t,indent=2))
    else:
        if args.m>100000:
            parser.error("Explicit expansion is deliberately capped at m=100000.")
        if args.seeds is None:
            parser.error("Supply --seeds path/to/complete_seeds.json.")
        seeds={x["m"]:x for x in json.loads(args.seeds.read_text())}
        C,T=materialize(t,seeds)
        print(json.dumps({"m":args.m,"A0":[x+1 for x in C],
                          "A1":[x+1 for x in T]},indent=2))
