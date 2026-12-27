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
    @location(2) @interpolate(flat) member_3: u32,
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
var<private> global_9: u32;

fn function_() {
    let _e18 = global_2;
    let _e19 = global_3;
    let _e20 = global_4;
    let _e21 = global_5;
    let _e23 = global.member;
    let _e29 = global.member[0i];
    let _e33 = global.member[1i];
    let _e37 = (fma(-(_e23), vec2<f32>(0.5f, 0.5f), _e18.xy).xy / vec2<f32>((_e29 * 0.5f), (_e33 * -0.5f)));
    let _e45 = (vec4<f32>(_e37.x, _e37.y, _e18.z, _e18.w).xyz * _e18.w);
    let _e50 = vec4<f32>(_e45.x, _e45.y, _e45.z, _e18.w);
    let _e53 = global_1.member_4;
    let _e55 = global_1.member_5;
    let _e57 = fma(_e45.xy, _e53, (_e55 * _e18.w));
    global_6 = vec4<f32>(_e57.x, _e57.y, _e50.z, _e50.w);
    global_7 = _e19;
    global_8 = _e20;
    global_9 = _e21;
    return;
}

@vertex
fn VSMain(@location(0) param: vec4<f32>, @location(1) param_1: vec2<f32>, @location(2) param_2: vec4<f32>, @builtin(instance_index) param_3: u32) -> VertexOutput {
    global_2 = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
    let _e12 = global_6;
    let _e13 = global_7;
    let _e14 = global_8;
    let _e15 = global_9;
    return VertexOutput(_e12, _e13, _e14, _e15);
}
