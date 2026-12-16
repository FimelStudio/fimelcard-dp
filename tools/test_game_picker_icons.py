"""Run the public picker regression with real ServerPlayers in a disposable 26.2 world."""
from pathlib import Path
import subprocess
import sys

if __name__ == '__main__':
    raise SystemExit(subprocess.run([
        sys.executable, str(Path(__file__).with_name('test_sanguosha_players.py')),
        '--suite', 'picker', *sys.argv[1:]
    ]).returncode)
