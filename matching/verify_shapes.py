"""Reproduce the five simple matches modulo 43. Python 3.9+, standard library only."""
p=43
def row(P,m):
    a,b,c,z,u,v,x=P
    U=[x];Z=[z]
    for j in range(7):
        x=(u+(v+z)*x)*pow(z-v-x,-1,m)%m
        U.append(x)
        if j<6:
            z=(a+b*z)*pow(1+c*z,-1,m)%m
            Z.append(z)
    assert len(set(t%p for t in U))==8 and len(set(t%p for t in Z))==7
    assert all((u+2*v*t+t*t)%p for t in U) and (b-a*c)%p and (v*v-u)%p
    return U
def shapes(U,m):
    return [(b-a)*(d-c)*pow((c-a)*(d-b),-1,m)%m for a,b,c,d in zip(U,U[1:],U[2:],U[3:])]
def C(z,m):
    i,a,s=z[7:]
    U=[(a+pow(u-i,-1,m))%m for u in row(z[:7],m)]
    assert s%p and all((u*u-s)%p for u in U)
    return [(b*b-s)*pow((a+b)*(b+c),-1,m)%m for a,b,c in zip(U,U[1:],U[2:])]
def X(c):
    for t in range(2,p):
        x=[0,1,t]
        for v in c:
            a,b,d=x[-3:]
            D=((b-a)-v*(d-a))%p
            if not D:break
            x.append(((b-a)*d-v*(d-a)*b)*pow(D,-1,p)%p)
        if len(x)==9:
            assert shapes(x,p)==c
            return x
def jac(f,z):
    """Transposed Jacobian by first-order Taylor expansion modulo p^2."""
    m=p*p
    base=f(z,m)
    return [[((a-b)//p)%p for a,b in zip(f(z[:j]+[z[j]+p]+z[j+1:],m),base)] for j in range(len(z))]
def elim(rows):
    rows=[r[:] for r in rows];d=1;r=0
    for i in range(len(rows[0])):
        z=next((j for j in range(r,len(rows)) if rows[j][i]%p),None)
        if z is None:continue
        if z!=r:rows[r],rows[z]=rows[z],rows[r];d=-d
        t=rows[r][i]%p
        d=d*t%p
        for j in range(r+1,len(rows)):
            h=rows[j][i]*pow(t,-1,p)%p
            rows[j]=[(a-h*b)%p for a,b in zip(rows[j],rows[r])]
        r+=1
    return r,d
def check(A,B,sol):
    L=[]
    for Z in [A,B]:
        assert elim(jac(row,Z))[0]==7
        assert elim(jac(lambda z,m:shapes(row(z,m),m),Z))[0]==4
    assert shapes(row(A,p),p)!=shapes(row(B,p),p)
    for a,b in sol:
        c=C(A+a,p)
        assert c==C(B+b,p)
        X0=X(c)
        assert len(set(X0))==9
        u,v=jac(C,A+a),jac(C,B+b)
        r,d=elim(u[-3:]+[[-s for s in t] for t in v[-3:]])
        assert r==6 and elim(u)[0]==6 and elim(v)[0]==6
        L.append((a,b,c,X0,d))
    return L

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    A=[37,17,34,0,4,23,41]
    B=[30,38,2,42,4,23,31]
    candidates=[
        ([42,15,13],[14,2,1]),
        ([17,1,12],[17,1,12]),
        ([40,30,42],[17,16,15]),
        ([17,16,15],[40,30,42]),
        ([14,2,1],[42,15,13])
    ]
    result=check(A,B,candidates)
    assert len({tuple(t[2]) for t in result})==5
    assert [t[-1] for t in result]==[9,18,19,19,9]
    print('Prime',p)
    for Z in [A,B]:
        print('Parameters',Z,'lower row',row(Z,p),'shape',shapes(row(Z,p),p))
    print('Each lower row has Jacobian rank 7 and its shape has rank 4.')
    print('Each unrestricted map to the top cross ratios has rank 6.')
    for a,b,c,x,d in result:
        print('Triples',a,b,'cross ratios',c,'reconstructed row',x,'matching determinant',d)
    print('PASS')
