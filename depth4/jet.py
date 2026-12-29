"""First correction digit test for depth four. Run after scan.cpp."""
from pathlib import Path
from functools import cache
from collections import defaultdict, Counter
p=19
here=Path(__file__).resolve().parent
def numbers(s):return tuple(map(int,s.split()))
def pair(x):return (x,1) if x!=p else (1,0)
def axis(q):
    if q<p*p:return (q//p,q%p,1),(0,1)
    if q<p*p+p:return (q-p*p,1,0),(0,2)
    assert q==p*p+p
    return (1,0,0),(1,2)
def update(q,x,y):
    (a,b,c),_=axis(q)
    u,v=pair(x);w,d=pair(y)
    den=(v*w-u*d)%p
    num=(a*v*d+b*(u*d+w*v)+c*u*w)%p
    assert den or num
    return num*pow(den,-1,p)%p if den else p
@cache
def local(q,x,y,z):
    (a,b,c),free=axis(q)
    u,v=pair(x);w,d=pair(y);t,h=pair(z)
    D=v*w-u*d
    N=a*v*d+b*(u*d+v*w)+c*u*w
    residual=h*N-t*D
    assert residual%p==0
    ga=[h*v*d,h*(u*d+v*w),h*u*w]
    gx=h*(b*d+c*w)+t*d if x!=p else h*(a*d+b*w)-t*w
    gy=h*(b*v+c*u)-t*v if y!=p else h*(a*v+b*u)+t*u
    gz=-D if z!=p else N
    return tuple(j%p for j in (ga[free[0]],ga[free[1]],gx,gy,gz,residual//p))
def insert(M,row):
    row={i:a%p for i,a in row.items() if a%p}
    while row:
        j=max(row)
        if j==0:return False
        if j not in M:
            r=pow(row[j],-1,p)
            M[j]={i:v*r%p for i,v in row.items()}
            return True
        factor=row[j]
        for i,c in M[j].items():
            a=(row.get(i,0)-factor*c)%p
            if a:row[i]=a
            else:row.pop(i,None)
    return True
@cache
def transitions(w):
    # Every shift, and the involutions i -> h-i on their domains.
    # A Mobius graph is bilinear, symmetric for an involution.
    rows=[]
    for reverse in (False,True):
        values=range(4,15) if reverse else range(1,7)
        for h in values:
            pairs=[(i,h-i if reverse else i+h) for i in range(10)]
            pairs=[(i,j) for i,j in pairs if 0<=j<10 and (not reverse or i<=j)]
            n=3 if reverse else 4
            if len(pairs)<n:continue
            def coeff(X,Y):
                u,v=X; t,r=Y
                if reverse:return (v*r,u*r+v*t,u*t)
                return (v*r,u*r,v*t,u*t)
            C=[coeff(pair(w[i]),pair(w[j])) for i,j in pairs]
            L={}
            for g in C:
                assert insert(L,dict(enumerate(g,1)))
            if len(L)!=n-1:continue
            free=next(k for k in range(1,n+1) if k not in L)
            q=[0]*(n+1)
            q[free]=1
            for k in sorted(L):
                q[k]=-sum(q[t]*a for t,a in L[k].items())%p
            def val(G):return sum(a*b for a,b in zip(q[1:],G))
            def delta(x):return (1,0) if x!=p else (0,1)
            linear={}
            for (i,j),g in zip(pairs,C):
                v=val(g)
                assert v%p==0
                row={0:v//p}
                row[30+i]=val(coeff(delta(w[i]),pair(w[j])))
                row[30+j]=row.get(30+j,0)+val(coeff(pair(w[i]),delta(w[j])))
                for t,a in enumerate(g,1):
                    if t!=free:row[40+t]=a
                # Eliminate extra projective matrix coordinates locally.
                if not insert(linear,row):return [{0:1}]
            rows.extend(row for k,row in linear.items() if k<40)
    return rows
def patterns():
    pat=defaultdict(set)
    for line in (here/'orbits19.txt').open():
        w=numbers(line)
        I=tuple(i for i,x in enumerate(w) if x!=p)
        if len(I)<=2:continue
        # Only normalized representatives are needed because the table
        # is closed under common translations and nonzero dilations.
        if w[I[0]]:continue
        v=tuple(w[i] for i in I)
        if next((x for x in v if x),1)==1:pat[I].add(v)
    out={}
    for I,V in pat.items():
        forms=[]
        for v in sorted(V, reverse=True):
            if 1 in v:
                a=30+I[0];b=30+I[v.index(1)]
                forms.append([{30+i:1,a:x-1,b:-x} for i,x in zip(I,v) if 30+i not in (a,b)])
            elif len(V)==1:
                forms.append([{30+i:1,30+I[0]:-1} for i in I[1:]])
        out[I]=forms
    return out
def test(M,groups,i=0):
    if i==len(groups):return True
    for block in groups[i]:
        N=M.copy()
        if all(insert(N,row) for row in block) and test(N,groups,i+1):return True
    return False
def scan(data,pat):
    passes=Counter()
    retained=[]
    @cache
    def first(a):
        return tuple(update(a,x,y) for x,y in zip(data,data[1:]))
    @cache
    def propagation(a,b,r):
        M={}
        for q,U,W,Q,X,Z in [(a,data,first(a),1,0,7),(b,first(a),r,3,7,19)]:
            for i,z in enumerate(W):
                A,B,C,D,E,F=local(q,U[i],U[i+1],z)
                row={Q:A,Q+1:B,Z+i:E,0:F}
                if X:row.update({X+i:C,X+i+1:D})
                if not insert(M,row):return None
        return M
    for line in (here/'full19.txt').open():
        (a,b,q,f,g),r,w=map(numbers,line.split(':'))
        assert len(r)==11 and len(w)==10
        passes['start']+=1
        base=propagation(a,b,r)
        if base is None:continue
        M=base.copy()
        for i,z in enumerate(w):
            A,B,C,D,E,F=local(q,r[i],r[i+1],z)
            if not insert(M,{5:A,6:B,19+i:C,20+i:D,30+i:E,0:F}):break
        else:
            passes['edges']+=1
            if not all(insert(M,row) for row in transitions(w)):
                if (a,b,q)==(82,323,39):print('Path (82,323,39) excluded by terminal first corrections')
                continue
            passes['orbit']+=1
            groups=[]
            for x in set(w):
                I=tuple(i for i,y in enumerate(w) if y==x)
                if len(I)>=3:groups.append(pat.get(I,[]))
            if test(M,sorted(groups,key=len)):
                passes['clusters']+=1
                retained.append(line)
    print('Counts',dict(passes))
    print('Distinct first axes',len(set(line.split()[0] for line in retained)))
    print('Flags',dict(Counter(tuple(line.split()[3:5]) for line in retained)))
    return retained
if __name__=='__main__':
    data=numbers((here/'data19.txt').read_text())
    assert len(data)==13 and all(0<=x<p for x in data)
    pat=patterns()
    retained=scan(data,pat)
    if data==(2,11,4,9,13,14,12,5,8,3,1,15,6):
        assert len(retained)==3511
        assert len(set(line.split()[0] for line in retained))==197
        assert not any(line.startswith('82 323 39 ') for line in retained)
    (here/'filtered19.txt').write_text(''.join(retained))
