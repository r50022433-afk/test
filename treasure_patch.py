from pathlib import Path
p=Path('/mnt/data/alpha054_work/treasure.gd')
s=p.read_text()
insert='''\nfunc pull_toward(target_position: Vector2, delta: float) -> void:\n    if was_collected:\n        return\n    var distance := global_position.distance_to(target_position)\n    if distance < 185.0 and distance > 24.0:\n        global_position = global_position.move_toward(target_position, 300.0 * delta)\n'''
if 'func pull_toward' not in s:
    s=s.replace('\nfunc _draw() -> void:', insert+'\nfunc _draw() -> void:')
p.write_text(s)
