"""Apply this branch's registry/command syntax after running generators.
Run from any directory: python tools/apply_version_compat.py
Only runtime data is converted; gameplay order/conditions remain unchanged.
"""
import json,re
from pathlib import Path
def dump(p,d):p.write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
def pred(v):
 if isinstance(v,list):return {'type':'minecraft:all_of','terms':[pred(x) for x in v]}
 if not isinstance(v,dict):return v
 v={k:modern(x) for k,x in v.items()}
 typ=v.pop('condition',None)
 if typ:
  v['type']=typ
  if typ=='minecraft:value_check':v['type']='minecraft:int_value_check';v['test']=v.pop('range')
  if typ=='minecraft:reference':return v['name']
 return v
def modifier(v):
 if isinstance(v,list):
  return modifier(v[0]) if len(v)==1 else {'type':'minecraft:sequence','functions':[modifier(x) for x in v]}
 if not isinstance(v,dict):return v
 v=modern(v)
 if 'function' in v:v['type']=v.pop('function')
 return v
def modern(v):
 if isinstance(v,list):return [modern(x) for x in v]
 if not isinstance(v,dict):return v
 out={}
 for k,x in v.items():
  if k=='condition' and isinstance(x,str) and x.startswith('minecraft:'):
   out['type']='minecraft:int_value_check' if x=='minecraft:value_check' else x
  elif k=='range' and v.get('condition')=='minecraft:value_check':out['test']=modern(x)
  elif k=='conditions' and isinstance(x,list):out['condition']=pred(x)
  elif k=='functions':out['modifier']=modifier(x)
  elif k=='function' and isinstance(x,str) and x.startswith('minecraft:'):out['type']=x
  else:out[k]=modern(x)
 return out
def legacy(v):
 if isinstance(v,list):return [legacy(x) for x in v]
 if not isinstance(v,dict):return v
 out={}
 for k,x in v.items():
  if k in ('entity_type','minecraft:entity_type'):out['type']=x
  elif k.startswith(('type_specific/','minecraft:type_specific/')):out['type_specific']={'type':'minecraft:'+k.split('/')[-1],**legacy(x)}
  elif k=='entity_tags':
   assert set(x)=={'all_of'},x
   out.setdefault('nbt',{})['Tags']=x['all_of']
  else:out[k]=legacy(x)
 return out

def apply(root):
 fmt=json.loads((root/'pack.mcmeta').read_text(encoding='utf8'))['pack']['min_format']
 fmt=fmt[0] if isinstance(fmt,list) else fmt
 old=fmt<107;new=fmt>=121
 for p in (root/'data').rglob('*.json'):
  d=json.loads(p.read_text(encoding='utf8'));n=legacy(d) if old else d
  if new:
   n=modern(d)
   if '/predicate/' in p.as_posix():n=pred(d)
   if '/item_modifier/' in p.as_posix():n=modifier(d)
   if '/advancement/' in p.as_posix():
    for c in n.get('criteria',{}).values():
     for k in ('player','entity'):
      x=c.get('conditions',{}).get(k)
      if isinstance(x,list):c['conditions'][k]=pred(x)
  if n!=d:dump(p,n)
 if new:
  for p in (root/'data').rglob('*.mcfunction'):
   s=p.read_text(encoding='utf8');lines=[]
   for line in s.splitlines(True):
    if 'predicate {' in line:
     line=line.replace('condition:', 'type:').replace('minecraft:value_check','minecraft:int_value_check')
     if 'minecraft:int_value_check' in line:line=re.sub(r'\brange:', 'test:', line)
    if 'item modify ' in line:line=line.replace('function:', 'type:')
    line=re.sub(r'\bName:', 'id:', line);line=re.sub(r'\bProperties:', 'properties:', line)
    lines.append(line)
   t=''.join(lines)
   if t!=s:p.write_text(t,encoding='utf8')
if __name__=='__main__':apply(Path(__file__).resolve().parents[1])
