struct Camera {
    // Center in tiles, then clip units per tile.
    view: vec4<f32>,
};
@group(0) @binding(0) var<uniform> camera: Camera;
@group(0) @binding(1) var sheet: texture_2d<f32>;
@group(0) @binding(2) var sheet_sampler: sampler;

struct Out {
    @builtin(position) pos: vec4<f32>,
    @location(0) uv: vec2<f32>,
};

@vertex
fn vs_tile(
    @builtin(vertex_index) i: u32,
    @location(0) tile: vec4<f32>,
    @location(1) uv: vec4<f32>,
) -> Out {
    var q = vec2<f32>(0.0, 0.0);
    if i == 1u || i == 2u || i == 4u { q.x = 1.0; }
    if i == 2u || i == 4u || i == 5u { q.y = 1.0; }
    // Tiles without a picture have the size 0.
    let p = (tile.xy + q * tile.zw - camera.view.xy) * camera.view.zw;
    var o: Out;
    o.pos = vec4<f32>(p.x, -p.y, 0.0, 1.0);
    o.uv = mix(uv.xy, uv.zw, q);
    return o;
}

@fragment
fn fs_tile(v: Out) -> @location(0) vec4<f32> {
    return textureSample(sheet, sheet_sampler, v.uv);
}
