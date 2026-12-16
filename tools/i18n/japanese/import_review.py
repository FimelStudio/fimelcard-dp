"""Import numbered, UTF-8 Japanese review lines against a frozen Chinese list."""
import argparse,json
from pathlib import Path

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('namespace');parser.add_argument('source',type=Path);parser.add_argument('review',type=Path)
    args=parser.parse_args()
    originals=json.loads(args.source.read_text(encoding='utf-8-sig'))
    target=Path(__file__).parent/(args.namespace+'.json')
    data=json.loads(target.read_text(encoding='utf8')) if target.exists() else {}
    for line in args.review.read_text(encoding='utf-8-sig').splitlines():
        if not line.strip() or line.startswith('#'):continue
        number,text=line.split(' ',1)
        data[originals[int(number)]]=text.replace('\\n','\n')
    target.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(args.namespace,len(data),'reviewed phrases')
