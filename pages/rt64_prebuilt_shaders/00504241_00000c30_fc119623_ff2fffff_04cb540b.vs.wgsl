struct type_5 {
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

var<immediate> global: type_5;
var<private> global_1: vec4<f32>;
var<private> global_2: vec2<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: u32;
var<private> global_5: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;

fn function_() {
    let _e11 = global_1;
    let _e12 = global_2;
    let _e13 = global_3;
    let _e14 = global_4;
    let _e17 = global.member_4;
    let _e19 = global.member_5;
    let _e22 = fma(_e11.xy, _e17, (_e19 * _e11.w));
    global_5 = vec4<f32>(_e22.x, _e22.y, _e11.z, _e11.w);
    global_6 = _e12;
    global_7 = _e13;
    global_8 = _e14;
    return;
}

@vertex
fn VSMain(@location(0) param: vec4<f32>, @location(1) param_1: vec2<f32>, @location(2) param_2: vec4<f32>, @builtin(instance_index) param_3: u32) -> VertexOutput {
    global_1 = param;
    global_2 = param_1;
    global_3 = param_2;
    global_4 = param_3;
    function_();
    let _e12 = global_5;
    let _e13 = global_6;
    let _e14 = global_7;
    let _e15 = global_8;
    return VertexOutput(_e12, _e13, _e14, _e15);
}
