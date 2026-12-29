"""Run all new finite checks and compare output against the supplied transcripts."""
import sys, subprocess, argparse
from pathlib import Path
import difflib, concurrent.futures
if not __debug__:
    raise RuntimeError("Enable Python assertions.")
root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser()
parser.add_argument('--depth4',action='store_true',help='also rebuild and check all nine 19-adic cases')
args=parser.parse_args()
tests=[('period','vari','verification'),('recovery','verify_variation','variation'),
       ('matching','verify_shapes','shapes'),('matching','verify_conic','conic'),
       ('matching','verify_degrees','degrees'),('matching','recover','recover')]
if args.depth4:
    tests.insert(0,('depth4','replay_obstruction','verification'))
def check(item):
    folder,command,log=item
    where=root/folder
    result=subprocess.run([sys.executable,'-B',command+'.py'],cwd=where,check=True,text=True,stdout=subprocess.PIPE)
    ref=(where/(log+'.log')).read_text()
    if result.stdout.splitlines()!=ref.splitlines():
        raise ValueError('\n'.join(difflib.unified_diff(ref.splitlines(),result.stdout.splitlines())))
    print('PASS',folder+'/'+command+'.py',flush=True)
with concurrent.futures.ThreadPoolExecutor(2) as ex:
    list(ex.map(check,tests))
print('All selected certificates agree with their logs.')
