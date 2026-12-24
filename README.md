# tilemap

Layered tile maps with 16 and 47 tile auto-tiling, dirty chunks and an optional instanced GPU renderer.

Part of the official [fero-crates](https://github.com/fero-crates) ecosystem for the [Fero](https://github.com/fero-lang/fero) programming language.

- `TileMap`: layers of materials. After a change only the 16 x 16 chunks around it are worked out again.
- `TileSet` and `Rule`: how a material looks and what it connects to, with 16 pictures for walls and pipes, 47 for ground and rock, or random variants.
- `Neighbors`: the masks behind it, to use with a map of your own.
- `TileRenderer`: keeps the tiles on the GPU and draws the visible chunks with one call per row.

## Usage

Add `tilemap` to your `fero.toml`:

```toml
[dependencies]
math = "0.2.1"
tilemap = "0.1"
```

```fero
use math::IVec2;
use tilemap::{Rule, TileMap, TileSet};

let mut set = TileSet::new();
let wall = set.add(Rule::Edges(0));
let gate = set.add(Rule::Single(16));
set.join(wall, gate);

let mut map = TileMap::new(64, 64, 1, set);
for x in 3..8 {
    map.set(0, IVec2::new(x, 5), if x == 5 { gate } else { wall });
}
assert_eq!(map.refresh().len(), 1); // one chunk changed
assert_eq!(map.picture(0, IVec2::new(3, 5)), Some(1)); // open to the east only
assert_eq!(map.picture(0, IVec2::new(4, 5)), Some(5)); // east and west
assert_eq!(map.picture(0, IVec2::new(5, 5)), Some(16));
assert_eq!(map.picture(0, IVec2::new(9, 5)), None);
```

`fero run --example cave` digs a tunnel and prints the borders.

## Features

- `gpu`: `TileRenderer` for DX12, Vulkan, Metal and WebGPU, with `atlas::UvRect` for the pictures.

## Documentation

API documentation is hosted on the [Fero Registry](https://fero-lang.github.io/registry/crates/tilemap.html).

## License

MIT
