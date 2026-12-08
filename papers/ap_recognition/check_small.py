"""Bounded original independent sanity check; not a general proof."""
from itertools import combinations

def free(a, k):
    return not any(all(x+i*(y-x) in a for i in range(k))
                   for x,y in combinations(sorted(a), 2))

def powerset(m):
    return [frozenset(i+1 for i in range(m) if b>>i&1)
            for b in range(1<<m)]

def suffix(m, k, t):
    M=1+(k-1)*(m-1)
    L=2*M-1
    return frozenset({m+L}|{j*L+m+(j-1)*(m-x)
                          for j in range(2,k) for x in t})

def rank_mod(rows,p):
    rows=[list(r) for r in rows]
    n=len(rows)
    q=0
    for j in range(n):
        i=next((i for i in range(q,n) if rows[i][j]%p),None)
        if i is None:
            continue
        rows[i],rows[q]=rows[q],rows[i]
        inv=pow(rows[q][j]%p,-1,p)
        rows[q]=[(v*inv)%p for v in rows[q]]
        for i in range(q+1,n):
            a=rows[i][j]%p
            if a:
                rows[i]=[(x-a*y)%p for x,y in zip(rows[i],rows[q])]
        q+=1
    return q

pairs=0
for k in range(3,7):
    for m in range(1,7):
        f=[a for a in powerset(m) if free(a,k)]
        ss=[suffix(m,k,t) for t in f]
        M=1+(k-1)*(m-1)
        N=(k-1)*(2*M-1)+M
        assert len(set(ss))==len(f)
        assert all(m<q<=N for s in ss for q in s)
        mat=[]
        for a in f:
            row=[]
            for t,s in zip(f,ss):
                actual=free(a|s,k)
                assert actual == (not a&t), (m,k,a,t,s)
                row.append(int(actual))
                pairs+=1
            mat.append(row)
        assert rank_mod(mat,2)==len(f)
        assert rank_mod(mat,3)==len(f)
        print(f"k={k} m={m} F={len(f)} N={N} ranks_mod_2_3={len(f)}")
print(f"PASS: {pairs} compatibility pairs; 24 matrices, two fields each.")
