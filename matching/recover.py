"""Exact rational reconstruction from a supplied lower shape and >=4 cross ratios.

Call recover(row, {1: value, ...}) with distinct indices in 1..6. Inputs may
be integers or rational strings. This implements the generic chart only.
A failed chart is inconclusive and is never a negative existence test.
"""
from itertools import combinations
from flint import fmpq as Q, fmpq_poly as Poly

def det(u,v,w):
    return sum(u[i]*(v[(i+1)%3]*w[(i+2)%3]-v[(i+2)%3]*w[(i+1)%3]) for i in range(3))

def recover(row, observed):
    u=[Q(str(x)) for x in row]
    y={i:Q(str(x)) for i,x in observed.items()}
    if len(u)!=8 or len(set(u))!=8 or len(y)<4 or not set(y)<=set(range(1,7)):
        raise ValueError('Supply eight distinct finite entries and at least four indexed coordinates.')
    d=[Poly([x,-1]) for x in u]
    def equation(i):
        l,r,h=d[i-1:i+2]
        D=r*r*l*h
        L=r*(y[i]*(r*h+2*l*h+r*l)-l*h)
        H=y[i]*(l+r)*(r+h)-l*h
        return D,y[i]*D,L,H
    for selected in combinations(sorted(y),3):
        one,targets,linear,constant=zip(*(equation(i) for i in selected))
        A=det(one,targets,linear)
        B=-det(one,targets,constant)
        C=-det(one,constant,linear)
        W=det(constant,targets,linear)
        R=B*B-A*C
        if R.is_zero() or A.is_zero():
            continue
        for i in set(y)-set(selected):
            D,Y,L,H=equation(i)
            R=R.gcd(D*W-Y*C-L*B-H*A)
        # Remove poles, singular linear systems, double roots, forbidden increments.
        bad=A*(C-4*W)
        for q in d:
            bad*=q*(W*q*q+B*q+A)
        for q,r in zip(d,d[1:]):
            bad*=B*q*r+A*(q+r)
        while R.degree()>0 and (g:=R.gcd(bad)).degree()>0:
            R,rem=divmod(R,g)
            assert rem.is_zero()
        if R.degree()!=1:
            continue
        t=-R[0]/R[1]
        alpha=B(t)/(2*A(t))
        s=alpha**2-W(t)/A(t)
        U=[alpha+1/(x-t) for x in u]
        all_y={i:(U[i]**2-s)/((U[i-1]+U[i])*(U[i]+U[i+1])) for i in range(1,7)}
        if all(all_y[i]==val for i,val in y.items()):
            return (t,alpha,s),all_y
    raise ValueError('Inconclusive on this chart. No verified linear recovery.')
def example():
    # Two-layer shape. The intermediate row is an orbit of a projectivity.
    a,b,c,z,h,k,x=map(Q,[37,17,34,0,4,23,41])
    row=[x]
    for _ in range(7):
        x=(h+(k+z)*x)/(z-k-x)
        row.append(x)
        z=(a+b*z)/(1+c*z)
    t,alpha,s=map(Q,[2,3,5])
    U=[alpha+1/(u-t) for u in row]
    # Independent generation by inverse steps, before taking cross ratios.
    top=[Q(0)]
    for v in U:
        w=top[-1]
        top.append((1+v*w)/(v+s*w))
    assert len(set(top))==9
    y={i:(b-a)*(d-c)/((c-a)*(d-b)) for i,(a,b,c,d) in
       enumerate(zip(top,top[1:],top[2:],top[3:]),1)}
    for I in combinations(y,4):
        result,completion=recover(row,{i:y[i] for i in I})
        assert result==(t,alpha,s) and completion==y
    print('Lower representative',row)
    print('Upper cross ratios',y)
    print('All 15 subsets of four returned (t, alpha, s) =',result)
    print('All 30 omitted coordinates reconstructed exactly.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    example()
