"""Leading-scale tests for a reduced double root. Run replay_obstruction.py."""
from jet import p, axis, numbers
from collections import defaultdict
from functools import cache

@cache
def directions():
    rows=defaultdict(set)
    for line in open('orbits19.txt'):
        w=numbers(line)
        I=tuple(i for i,x in enumerate(w) if x!=p)
        if not I or w[I[0]]:continue
        if next((x for x in w if 0<x<p),1)!=1:continue
        rows[I].add(w)
    return rows

def invert(z):
    if z==p:return 0
    return pow(z,-1,p) if z else p

def centered(q,r):
    (a,b,c),_=axis(q)
    if (b*b-a*c)%p:return None
    if c:return tuple((b+y)%p if y!=p else p for y in r)
    return tuple((-invert(y))%p if y else p for y in r)

def linear(r,w):
    I=tuple(i for i,x in enumerate(w) if x==0)
    if not I:return True
    rows=[]
    for i in range(1,10):
        if not r[i] and r[i-1] and r[i+1]:
            assert i-1 in I and i in I
            rows.append((i,(invert(r[i-1])-invert(r[i+1]))%p))
    if len(rows)<2:return True
    i0,u=rows[0]
    if all(v==u for i,v in rows):return True
    i1,v=next((i,v) for i,v in rows if v!=u)
    for f in directions()[I]:
        if len(set(f[i] for i in I))==1:continue
        a=f[i0-1]+f[i0]; b=f[i1-1]+f[i1]
        if all(((v-u)*(f[j-1]+f[j]-a)-(k-u)*(b-a))%p==0 for j,k in rows):
            return True
    return False

def process(rows,which):

    for row in rows:
        (a,b,q,l,m),r,w=map(numbers,row.split(':'))
        r=centered(q,r)
        if r is None or which(r,w):
            yield row
def report(rows):
    return len(rows), len(set(row.split()[0] for row in rows))
def determinant_case(f,gaps):
    # ord s < twice the minimum order of a collapsed value.
    if any(len(J)%2 for J,u in gaps):return False
    fixed=None
    for J,u in gaps:
        t=sum(f[j] for j in J)%p
        if not u:
            if t:return False
        else:
            z=t*pow(u,-1,p)%p
            if fixed is None:fixed=z
            elif fixed!=z:return False
    return True

def second_case(f,gaps):
    # ord s >= twice the minimum order of a collapsed value.
    if any(len(J)==2 and (f[J[0]]+f[J[1]])%p for J,u in gaps):return False
    if all(len(J)==2 for J,u in gaps):return True
    for s in range(p):
        for J,u in gaps:
            if len(J)==2:continue
            A,B=1,0
            for k in J:
                A,B=(f[k]*A+s*B)%p,(f[k]*B+A)%p
            if B:break
        else:return True
    return False

@cache
def full_vectors(I):
    vectors=set()
    for f in directions()[I]:
        if len(set(f[i] for i in I))<2:continue
        for x in range(p):vectors.add(tuple((v+x)%p for v in f))
    vectors.add((1,)*10)
    return sorted(vectors)
    
def blocks(r,w):
    I=tuple(i for i,x in enumerate(w) if x==0)
    if not I:return True
    anchors=[i for i,x in enumerate(r) if x]
    gaps=[]
    for i,j in zip(anchors,anchors[1:]):
        J=tuple(k for k in range(i,j) if k in I)
        u=(invert(r[i])-invert(r[j])-sum(invert(w[k]) for k in range(i,j) if k not in I))%p
        if not J:assert u==0
        else:gaps.append((J,u))
    if all(len(J)%2==0 and u==0 for J,u in gaps):return True
    for f in full_vectors(I):
        if determinant_case(f,gaps) or second_case(f,gaps):return True
    return False


def audit(rows):
    a=list(process(rows,linear))
    b=list(process(a,blocks))
    assert b==list(process(rows,blocks))
    return report(rows),report(a),report(b),b

if __name__=='__main__':
    rows=open('filtered19.txt').read().splitlines()
    for item in audit(rows)[:3]:print(*item)
