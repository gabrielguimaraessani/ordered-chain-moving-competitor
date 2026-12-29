"""Recover a nine-label configuration from singular points. Standard Python only."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from math import isqrt

p=100003
assert all(p%d for d in range(2,isqrt(p)+1))
X=[66347,46495,50915,68802,87177,56834,93690,47655,71545]
types=[('012','567','136','146'),('123','456'),('234','345'),
       ('135','246'),('147','036'),('035','247')]
tags=sum(types,())
def reverse(s):
    return ''.join(str(7-int(i)) for i in s[::-1])
def sub(a,b):
    return [(x-y)%p for x,y in zip(a,b)]
def cross(A,B):
    a,b,c=A
    x,y,z=B
    return [(b*z-c*y)%p,(c*x-a*z)%p,(a*y-b*x)%p]
def dot(A,B):
    return sum(a*b for a,b in zip(A,B))%p
def rank(M):
    M=[list(row) for row in M]
    r=0
    for j in range(len(M[0])):
        for i in range(r,len(M)):
            if M[i][j]%p:break
        else:continue
        M[r],M[i]=M[i],M[r]
        inv=pow(M[r][j],-1,p)
        M[r]=[x*inv%p for x in M[r]]
        for k in range(r+1,len(M)):
            M[k]=[(a-b*M[k][j])%p for a,b in zip(M[k],M[r])]
        r+=1
    return r
def point(s):
    i,j,k=map(int,s)
    P=cross(sub(U[i],U[j]),sub(U[k],U[j]))
    assert P[2]
    return [a*pow(P[2],-1,p)%p for a in P]
def matrix(positions):
    M=[]
    for tag,key in zip(tags,positions):
        i,j,k=map(int,tag)
        for a in [i,k]:
            M.append([(int(h==a)-int(h==j))*w for h in range(1,8) for w in centres[key]])
    assert len(M)==28 and len(M[0])==21
    return M
def Q(V):
    return (V[1]**2-4*V[0]*V[2])%p

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    U=[[a*pow(y-x,-1,p)%p for a in (1,x+y,x*y)] for x,y in zip(X,X[1:])]
    assert all(Q(u)==1 for u in U)
    centres={tag:point(tag) for tag in tags}
    assert len(set(tuple(v) for v in centres.values()))==14
    for quad in combinations(('234','345','135','246'),3):
        assert rank([centres[t] for t in quad])==3
    print('All triples from the four frame points have rank 3.')
    M=matrix(tags)
    flat=sum((sub(u,U[0]) for u in U[1:]),[])
    assert any(flat) and all(dot(flat,row)==0 for row in M)
    ranks=Counter()
    compatible=[]
    for q in product(*(permutations(g) for g in types)):
        t=sum(q,())
        r=rank(matrix(t))
        ranks[r]+=1
        if r<21:compatible.append(t)
    assert ranks=={20:2,21:766}
    assert set(compatible)=={tags,tuple(map(reverse,tags))}
    print('All 768 labellings, 28 by 21 system. Ranks and frequencies',sorted(ranks.items()))
    print('Solutions only for identity and reversal.')
    D=[sub(b,a) for a,b in zip(U,U[1:])]
    assert all(Q(d)==4 for d in D)
    N=[[a[i]*a[j] for i,j in combinations_with_replacement(range(3),2)] for a in D]
    assert rank(N)==6
    assert rank(D)==3
    print('Seven quadratic evaluations have rank 6. The differences span dimension 3.')
    print('All checks passed.')
