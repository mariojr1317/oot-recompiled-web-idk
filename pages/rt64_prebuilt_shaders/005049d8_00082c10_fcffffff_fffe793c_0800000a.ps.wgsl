enable dual_source_blending;

struct type_7 {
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

struct type_9 {
    member: array<type_7>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(5)
var<storage> global: type_9;
var<private> global_1: vec4<f32>;
var<private> global_2: vec2<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: u32;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;

fn function_() {
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;

    let _e28 = global_1;
    let _e29 = global_3;
    let _e30 = global_4;
    switch i32(0u) {
        default: {
            if (_e28.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e35 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e29.xyz);
            let _e37 = fma(0f, 0f, _e29.w);
            let _e40 = fma(2.0078433f, step(_e35.x, -0.50392157f), _e35.x);
            let _e46 = fma(2.0078433f, step(_e35.y, -0.50392157f), _e35.y);
            let _e52 = fma(2.0078433f, step(_e35.z, -0.50392157f), _e35.z);
            let _e57 = fma(2.0078433f, step(_e37, -0.50392157f), _e37);
            let _e60 = clamp(fma(-2.0078433f, step(1.5039216f, _e57), _e57), 0f, 1f);
            let _e61 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e40), _e40), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e46), _e46), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e52), _e52), 0f, 1f), _e60);
            let _e71 = vec4<f32>(_e61.x, _e61.y, _e61.z, 0.03137255f);
            let _e75 = global.member[_e30].member_4;
            phi_11528_ = _e71;
            if (_e75 > 0u) {
                let _e96 = (f32(((_e75 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e71, vec4<f32>((f32(((_e75 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e75 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e75 >> u32(8u)) & 255u)) * 0.003921569f), _e96), vec4(_e96));
            }
            let _e101 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e60);
            phi_11530_ = _e101;
            phi_11531_ = true;
            break;
        }
    }
    let _e103 = phi_11529_;
    let _e105 = phi_11530_;
    let _e107 = phi_11531_;
    if !(_e107) {
        discard;
    }
    global_5 = _e105;
    global_6 = _e103;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_1 = param;
    global_2 = param_1;
    global_3 = param_2;
    global_4 = param_3;
    function_();
    let _e10 = global_5;
    let _e11 = global_6;
    return FragmentOutput(_e10, _e11);
}
