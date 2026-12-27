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

    let _e35 = global_2;
    let _e36 = global_4;
    let _e37 = global_5;
    switch i32(0u) {
        default: {
            let _e43 = global_1.member[_e37].member;
            if (_e35.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e48 = global.member[_e43].member;
            let _e50 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e48.xyz);
            let _e52 = fma(0f, 0f, _e48.w);
            let _e54 = fma(2.0078433f, step(_e52, -0.50392157f), _e52);
            let _e59 = fma(2.0078433f, step(_e50.x, -0.50392157f), _e50.x);
            let _e64 = fma(2.0078433f, step(_e50.y, -0.50392157f), _e50.y);
            let _e69 = fma(2.0078433f, step(_e50.z, -0.50392157f), _e50.z);
            let _e74 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e59), _e59), fma(-2.0078433f, step(1.5039216f, _e64), _e64), fma(-2.0078433f, step(1.5039216f, _e69), _e69), fma(-2.0078433f, step(1.5039216f, _e54), _e54)).xyz);
            let _e77 = fma(2.0078433f, step(_e74.x, -0.50392157f), _e74.x);
            let _e83 = fma(2.0078433f, step(_e74.y, -0.50392157f), _e74.y);
            let _e89 = fma(2.0078433f, step(_e74.z, -0.50392157f), _e74.z);
            let _e97 = global.member[_e43].member_4;
            let _e108 = ((((_e97.xyz * _e36.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e77), _e77), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e83), _e83), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e89), _e89), 0f, 1f), f32()).xyz * (1f - _e36.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e112 = vec4<f32>(_e108.x, _e108.y, _e108.z, 1f);
            let _e118 = vec4<f32>(_e112.x, _e112.y, _e112.z, min(0.03137255f, 0.02745098f));
            let _e122 = global_1.member[_e37].member_4;
            phi_11528_ = _e118;
            if (_e122 > 0u) {
                let _e143 = (f32(((_e122 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e118, vec4<f32>((f32(((_e122 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e122 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e122 >> u32(8u)) & 255u)) * 0.003921569f), _e143), vec4(_e143));
            }
            let _e148 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e148;
            phi_11531_ = true;
            break;
        }
    }
    let _e150 = phi_11529_;
    let _e152 = phi_11530_;
    let _e154 = phi_11531_;
    if !(_e154) {
        discard;
    }
    global_6 = _e152;
    global_7 = _e150;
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
