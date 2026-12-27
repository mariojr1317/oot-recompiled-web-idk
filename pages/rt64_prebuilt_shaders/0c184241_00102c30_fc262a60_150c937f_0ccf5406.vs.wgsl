struct type_6 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_8 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: vec2<f32>,
    member_5: vec2<f32>,
}

struct VertexOutput {
    @builtin(position) member: vec4<f32>,
    @location(0) member_1: vec2<f32>,
    @location(1) member_2: vec4<f32>,
    @location(2) @interpolate(flat) member_3: vec4<f32>,
    @location(3) @interpolate(flat) member_4: u32,
}

@group(3) @binding(0)
var<uniform> global: type_6;
var<immediate> global_1: type_8;
var<private> global_2: vec4<f32>;
var<private> global_3: vec2<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: u32;
var<private> global_6: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;

fn function_() {
    let _e19 = global_2;
    let _e20 = global_3;
    let _e21 = global_4;
    let _e22 = global_5;
    let _e24 = global.member;
    let _e30 = global.member[0i];
    let _e34 = global.member[1i];
    let _e38 = (fma(-(_e24), vec2<f32>(0.5f, 0.5f), _e19.xy).xy / vec2<f32>((_e30 * 0.5f), (_e34 * -0.5f)));
    let _e46 = (vec4<f32>(_e38.x, _e38.y, _e19.z, _e19.w).xyz * _e19.w);
    let _e51 = vec4<f32>(_e46.x, _e46.y, _e46.z, _e19.w);
    let _e54 = global_1.member_4;
    let _e56 = global_1.member_5;
    let _e58 = fma(_e46.xy, _e54, (_e56 * _e19.w));
    global_6 = vec4<f32>(_e58.x, _e58.y, _e51.z, _e51.w);
    global_7 = _e20;
    global_8 = _e21;
    global_9 = _e21;
    global_10 = _e22;
    return;
}

@vertex
fn VSMain(@location(0) param: vec4<f32>, @location(1) param_1: vec2<f32>, @location(2) param_2: vec4<f32>, @builtin(instance_index) param_3: u32) -> VertexOutput {
    global_2 = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
    let _e13 = global_6;
    let _e14 = global_7;
    let _e15 = global_8;
    let _e16 = global_9;
    let _e17 = global_10;
    return VertexOutput(_e13, _e14, _e15, _e16, _e17);
}
