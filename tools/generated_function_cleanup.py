"""Remove only obsolete mcfunctions from explicitly generator-owned directories."""
from pathlib import Path


def prune_functions(root, directories, written):
    root = Path(root).resolve()
    keep = {Path(path).resolve() for path in written}
    if any(not path.is_relative_to(root) for path in keep):
        raise ValueError('Generated output escaped its function root')
    for name in directories:
        target = (root / name).resolve()
        if target == root or not target.is_relative_to(root):
            raise ValueError('Refusing to prune outside the owned subdirectory')
        if not target.is_dir():
            continue
        for path in target.rglob('*.mcfunction'):
            actual = path.resolve()
            if not actual.is_relative_to(target):
                raise ValueError('Generated function symlink escaped its directory')
            if actual not in keep:
                path.unlink()
        for path in sorted(target.rglob('*'), key=lambda p: len(p.parts), reverse=True):
            if path.is_dir() and not any(path.iterdir()):
                path.rmdir()
        if not any(target.iterdir()):
            target.rmdir()
