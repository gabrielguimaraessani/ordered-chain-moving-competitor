"""Run from the script's directory. The classifier reads each regenerated orbit list."""
from pathlib import Path
import json,sys,subprocess,shutil,tempfile,os
from scale import audit
if not __debug__:raise RuntimeError("Assertions must be enabled.")
here=Path(__file__).resolve().parent
cases=json.loads((here/'cases.json').read_text())
assert all(0<=int(x)<len(cases) for x in sys.argv[1:])
expected=json.loads((here/'counts.json').read_text())
print("Case | jets (paths, first axes) | isolated roots | all gaps")
with tempfile.TemporaryDirectory() as tmp:
    root=Path(tmp)
    shutil.copyfile(here/'jet.py',root/'jet.py')
    subprocess.run(['g++','-O3','-std=c++17',str(here/'scan.cpp'),'-o',str(root/'scan')],check=True)
    old=os.getcwd()
    try:
        os.chdir(root)
        for i,h,x,d,n in cases:
            if len(sys.argv)>1 and str(i) not in sys.argv[1:]:continue
            line=' '.join(map(str,x))+'\n'
            (root/'data19.txt').write_text(line)
            with open('full19.txt','w') as f:
                subprocess.run([str(root/'scan')],input=line,text=True,stdout=f,stderr=subprocess.PIPE,check=True)
            assert sum(1 for _ in open('orbits19.txt'))==357220
            assert sum(1 for _ in open('full19.txt'))==n
            subprocess.run([sys.executable,'-B','jet.py'],stdout=subprocess.PIPE,check=True)
            r,a,b,s=audit(Path('filtered19.txt').read_text().splitlines())
            if d:
                path=tuple(19*g+t for g,t in zip(h[:6:2],h[1:6:2]))
                assert any(tuple(map(int,z.split()[:3]))==path for z in s)
            print(i,r,a,b,flush=True)
            assert [*r,*a,*b]==expected[i]
    finally:os.chdir(old)
print("All requested cases passed.")
