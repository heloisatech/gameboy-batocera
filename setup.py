# Desenvolvedora Heloisa Lima | https://github.com/heloisatech
from pathlib import Path
import sys, tempfile, os
root = Path('/userdata')
conf = root/'system/batocera.conf'
backup = root/'system/gb-corujagames.original'
assets = root/'shaders/gb-corujagames'
preset = root/'shaders/configs/gb-corujagames'
settings = {'gb.shaderset':'gb-corujagames'}
settings['gb-renderer.shader'] = None
settings['gb.retroarchcore.gambatte_gb_colorization'] = 'disabled'
print('Desenvolvedora Heloisa Lima | https://github.com/heloisatech')
mode = sys.argv[1:]
if mode not in ([], ['restore']):
    sys.exit('Use sh install.sh ou sh install.sh restore')
if not conf.is_file() or conf.is_symlink():
    sys.exit('Confira /userdata/system/batocera.conf. É necessário um arquivo regular.')
def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as tmp:
        tmp.write(data)
    try:
        os.chmod(tmp.name, path.stat().st_mode & 0o777 if path.exists() else 0o644)
        os.replace(tmp.name,path)
    finally:
        Path(tmp.name).unlink(missing_ok=True)
def managed(line):
    return b'=' in line and line.split(b'=',1)[0].strip().decode(errors='replace') in settings
lines = conf.read_bytes().splitlines(keepends=True)
rest = b''.join(x for x in lines if not managed(x))
if rest and not rest.endswith(b'\n'):
    rest += b'\n'
if mode == ['restore']:
    if not backup.is_file():
        sys.exit('Nenhuma instalação ativa encontrada.')
    old = backup.read_bytes()
    if not all(map(managed, old.splitlines())):
        sys.exit('Backup inválido. Configuração preservada.')
    write(conf,rest+old)
    backup.unlink()
    print('Opções anteriores do Game Boy restauradas. O shader continua disponível no menu.')
else:
    if not backup.exists():
        write(backup,b''.join(x for x in lines if managed(x)))
    for name in ('gb-corujagames.glsl','gb-corujagames.glslp'):
        write(assets/name,Path(name).read_bytes())
    for suffix in ('','-low-gpu'):
        write(preset/('rendering-defaults'+suffix+'.yml'),
              b'# Desenvolvedora Heloisa Lima | https://github.com/heloisatech\ndefault:\n  shader: gb-corujagames/gb-corujagames\n  scanline: false\n')
    write(conf,rest+''.join(f'{k}={v}\n' for k,v in settings.items() if v is not None).encode())
    print('Shader instalado com sucesso. GB Colorization Off definida para Gambatte. Reinicie o Batocera pelo menu.')

