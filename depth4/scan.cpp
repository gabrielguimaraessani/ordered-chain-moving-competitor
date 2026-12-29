#include<bits/stdc++.h>
using namespace std;
#ifndef PP
#define PP 19
#endif
const int p=PP,N=p+1,R=p*p+p+1;
int norm(int a){return (a%p+p)%p;}
int iv[N];
int rat(int a,int b){a=norm(a);b=norm(b);return b?a*iv[b]%p:(a?p:N);}
int u(int x){return x==p?1:x;}
int v(int x){return x==p?0:1;}
using row=array<int,10>;
vector<array<int,N>> trie(2);
ofstream out("orbits19.txt");
void add(row r){
 bool fresh=false; int j=1;
 for(int x:r){
 if(x<0||x>=N)abort();
 int c=trie[j][x];if(!c){fresh=true;c=trie.size();trie[j][x]=c;trie.emplace_back();}j=c;
 }
 if(fresh){for(int x:r)out<<x<<" ";out<<"\n";}
}
void patterns(){
 row r;
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){
 for(int i=0;i<=10;i++){for(int j=0;j<10;j++)r[j]=(j<i?x:y);add(r);}
 for(int n=2;n<=10;n++) for(int a=0;a<n;a++){
 for(int j=0;j<10;j++)r[j]=(j%n==a?x:y);add(r);}
 if(x==y)continue;
 for(int z=0;z<N;z++)if(z!=x&&z!=y){
 for(int i=1;i<=8;i++){for(int j=0;j<10;j++)r[j]=j<i?x:(j==i?y:z);add(r);}
 // n>=2, n=1 covered below. satellites: send infinity to x,0 to y,1 to z
 int d0=norm(u(z)*v(x)-v(z)*u(x)),d1=norm(v(z)*u(y)-u(z)*v(y));
 for(int n=2;n<10;n++)for(int a=0;a<n&&a+n<10;a++){
 for(int j=0;j<10;j++)r[j]=j%n==a?rat(d1*u(x)*(j/n)+d0*u(y),d1*v(x)*(j/n)+d0*v(y)):x;
 add(r);}
 }}
 for(int a=0;a<=p;a++)for(int b=0;b<(a==p?1:p);b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){
 int aa=a==p?0:1,bb=a==p?1:a,cc=a==p?c:b,dd=d;
 if(a<p&&c)continue;
 if(norm(aa*dd-bb*cc)==0)continue;
 for(int x=0;x<N;x++){
 r[0]=x;
 for(int j=1;j<10;j++){int t=r[j-1];r[j]=rat(aa*u(t)+bb*v(t),cc*u(t)+dd*v(t));}
 add(r);
 }}
}
int terms[10];
long long total=0,hits=0,full=0;
void emit(int j,int loc,int a,int b,int q,bool part,bool star,int*row2){
 if(j==10){
 hits++;if(!part&&!star)full++;
 cout<<a<<' '<<b<<' '<<q<<' '<<part<<' '<<star<<" :";
 for(int i=0;i<11;i++)cout<<" "<<row2[i];cout<<" :";
 for(int t:terms)cout<<" "<<t;cout<<"\n";
 return;}
 int m=terms[j];
 for(int x=(m==N?0:m);x<=(m==N?p:m);x++){
 int c=trie[loc][x];if(!c)continue;terms[j]=x;emit(j+1,c,a,b,q,part,star,row2);
 }terms[j]=m;
}
unsigned char val[R][N*N];
void init(){
 for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)iv[i]=j;
 for(int q=0;q<R;q++){
 int a=q<p*p?q/p:(q==p*p+p?1:q-p*p),b=q<p*p?q%p:(q==p*p+p?0:1),c=q<p*p?1:0;
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){
 val[q][x*N+y]=rat(a*v(x)*v(y)+b*(u(x)*v(y)+u(y)*v(x))+c*u(x)*u(y),u(y)*v(x)-u(x)*v(y));
 }}
 patterns();cerr<<"nodes "<<trie.size()<<endl;
}
void check(int a,int b, int*row2,bool part,int j=0){
 for(int k=j;k<=10;k++)if(row2[k]==N){
 for(int x=0;x<N;x++){row2[k]=x;check(a,b,row2,true,k+1);}row2[k]=N;return;}
 int inds[10];for(int i=0;i<10;i++)inds[i]=row2[i]*N+row2[i+1];
 total+=R;
 for(int q=0;q<R;q++){
 int loc=1,j=0;
 for(;j<10;j++){int t=val[q][inds[j]];if(t==N)break;loc=trie[loc][t];if(!loc)break;}
 if(!loc)continue;
 for(int i=0;i<10;i++)terms[i]=val[q][inds[i]];
 emit(j,loc,a,b,q,part,j<10,row2);
 }}
int main(){
 init();int t[13],z[12],w[11];for(int&i:t)if(!(cin>>i))abort();
 for(int a=0;a<R;a++){
 for(int i=0;i<12;i++){z[i]=val[a][t[i]*N+t[i+1]];if(z[i]==N)abort();}
 for(int b=0;b<R;b++){
 for(int i=0;i<11;i++)w[i]=val[b][z[i]*N+z[i+1]];
 check(a,b,w,false);
 }}
 cerr<<"evaluated "<<total<<" hits "<<hits<<" full "<<full<<"\n";
}
