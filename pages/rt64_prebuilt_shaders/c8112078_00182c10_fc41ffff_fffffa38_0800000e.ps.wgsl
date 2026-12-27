enable dual_source_blending;

struct type_9 {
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

struct type_11 {
    member: array<type_9>,
}

struct type_13 {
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

struct type_15 {
    member: array<type_13>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(2)
var<storage> global: type_11;
@group(0) @binding(5)
var<storage> global_1: type_15;
var<private> global_2: vec4<f32>;
var<private> global_3: vec2<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: u32;
var<private> global_6: vec4<f32>;
var<private> global_7: vec4<f32>;

fn function_() {
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;

    let _e36 = global_2;
    let _e37 = global_4;
    let _e38 = global_5;
    switch i32(0u) {
        default: {
            let _e44 = global_1.member[_e38].member;
            if (_e36.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e49 = global.member[_e44].member;
            let _e53 = global.member[_e44].member_3;
            let _e56 = fma(_e37.xyz, _e49.xyz, vec3<f32>(0f, 0f, 0f));
            let _e58 = fma(0f, 0f, _e53.w);
            let _e60 = fma(2.0078433f, step(_e58, -0.50392157f), _e58);
            let _e65 = fma(2.0078433f, step(_e56.x, -0.50392157f), _e56.x);
            let _e70 = fma(2.0078433f, step(_e56.y, -0.50392157f), _e56.y);
            let _e75 = fma(2.0078433f, step(_e56.z, -0.50392157f), _e56.z);
            let _e80 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e65), _e65), fma(-2.0078433f, step(1.5039216f, _e70), _e70), fma(-2.0078433f, step(1.5039216f, _e75), _e75), fma(-2.0078433f, step(1.5039216f, _e60), _e60)).xyz);
            let _e83 = fma(2.0078433f, step(_e80.x, -0.50392157f), _e80.x);
            let _e89 = fma(2.0078433f, step(_e80.y, -0.50392157f), _e80.y);
            let _e95 = fma(2.0078433f, step(_e80.z, -0.50392157f), _e80.z);
            let _e103 = global.member[_e44].member_4;
            let _e114 = ((((_e103.xyz * _e37.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e83), _e83), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e89), _e89), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e95), _e95), 0f, 1f), f32()).xyz * (1f - _e37.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e118 = vec4<f32>(_e114.x, _e114.y, _e114.z, 1f);
            let _e124 = vec4<f32>(_e118.x, _e118.y, _e118.z, min(0.03137255f, 0.02745098f));
            let _e128 = global_1.member[_e38].member_4;
            phi_11528_ = _e124;
            if (_e128 > 0u) {
                let _e149 = (f32(((_e128 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e124, vec4<f32>((f32(((_e128 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e128 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e128 >> u32(8u)) & 255u)) * 0.003921569f), _e149), vec4(_e149));
            }
            let _e154 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e154;
            phi_11531_ = true;
            break;
        }
    }
    let _e156 = phi_11529_;
    let _e158 = phi_11530_;
    let _e160 = phi_11531_;
    if !(_e160) {
        discard;
    }
    global_6 = _e158;
    global_7 = _e156;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_2 = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
    let _e10 = global_6;
    let _e11 = global_7;
    return FragmentOutput(_e10, _e11);
}
