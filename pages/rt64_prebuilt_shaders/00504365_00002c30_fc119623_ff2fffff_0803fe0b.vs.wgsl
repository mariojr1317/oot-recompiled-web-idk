struct type_8 {
    member: vec4<f32>,
    member_1: vec2<f32>,
    member_2: vec2<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec3<f32>,
    member_7: i32,
    member_8: vec3<f32>,
    member_9: i32,
    member_10: array<i32, 6>,
    member_11: array<i32, 2>,
}

struct type_10 {
    member: array<type_8>,
}

struct type_12 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: u32,
    member_5: f32,
    member_6: f32,
    member_7: f32,
    member_8: f32,
    member_9: f32,
    member_10: f32,
    member_11: f32,
    member_12: f32,
}

struct type_14 {
    member: array<type_12>,
}

struct type_16 {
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
    @location(2) @interpolate(flat) member_3: u32,
}

@group(0) @binding(2)
var<storage> global: type_10;
@group(0) @binding(5)
var<storage> global_1: type_14;
var<immediate> global_2: type_16;
var<private> global_3: vec4<f32>;
var<private> global_4: vec2<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: u32;
var<private> global_7: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;

fn function_() {
    let _e17 = global_3;
    let _e18 = global_4;
    let _e19 = global_5;
    let _e20 = global_6;
    let _e23 = global_2.member_4;
    let _e25 = global_2.member_5;
    let _e28 = fma(_e17.xy, _e23, (_e25 * _e17.w));
    let _e33 = vec4<f32>(_e28.x, _e28.y, _e17.z, _e17.w);
    let _e37 = global_1.member[_e20].member;
    let _e42 = global.member[_e37].member_2[0i];
    global_7 = vec4<f32>(_e33.x, _e33.y, (_e42 * _e17.w), _e33.w);
    global_8 = _e18;
    global_9 = _e19;
    global_10 = _e20;
    return;
}

@vertex
fn VSMain(@location(0) param: vec4<f32>, @location(1) param_1: vec2<f32>, @location(2) param_2: vec4<f32>, @builtin(instance_index) param_3: u32) -> VertexOutput {
    global_3 = param;
    global_4 = param_1;
    global_5 = param_2;
    global_6 = param_3;
    function_();
    let _e12 = global_7;
    let _e13 = global_8;
    let _e14 = global_9;
    let _e15 = global_10;
    return VertexOutput(_e12, _e13, _e14, _e15);
}
