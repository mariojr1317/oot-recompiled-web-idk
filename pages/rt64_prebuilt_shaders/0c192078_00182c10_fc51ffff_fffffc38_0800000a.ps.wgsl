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

    let _e34 = global_2;
    let _e35 = global_5;
    switch i32(0u) {
        default: {
            let _e41 = global_1.member[_e35].member;
            if (_e34.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e46 = global.member[_e41].member;
            let _e50 = global.member[_e41].member_3;
            let _e53 = fma(_e50.xyz, _e46.xyz, vec3<f32>(0f, 0f, 0f));
            let _e56 = fma(2.0078433f, step(_e53.x, -0.50392157f), _e53.x);
            let _e61 = fma(2.0078433f, step(_e53.y, -0.50392157f), _e53.y);
            let _e66 = fma(2.0078433f, step(_e53.z, -0.50392157f), _e53.z);
            let _e71 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e56), _e56), fma(-2.0078433f, step(1.5039216f, _e61), _e61), fma(-2.0078433f, step(1.5039216f, _e66), _e66), f32()).xyz);
            let _e74 = fma(2.0078433f, step(_e71.x, -0.50392157f), _e71.x);
            let _e80 = fma(2.0078433f, step(_e71.y, -0.50392157f), _e71.y);
            let _e86 = fma(2.0078433f, step(_e71.z, -0.50392157f), _e71.z);
            let _e90 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e74), _e74), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e80), _e80), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e86), _e86), 0f, 1f), 1f);
            let _e96 = vec4<f32>(_e90.x, _e90.y, _e90.z, min(0.03137255f, 0.02745098f));
            let _e100 = global_1.member[_e35].member_4;
            phi_11528_ = _e96;
            if (_e100 > 0u) {
                let _e121 = (f32(((_e100 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e96, vec4<f32>((f32(((_e100 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e100 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e100 >> u32(8u)) & 255u)) * 0.003921569f), _e121), vec4(_e121));
            }
            let _e126 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e126;
            phi_11531_ = true;
            break;
        }
    }
    let _e128 = phi_11529_;
    let _e130 = phi_11530_;
    let _e132 = phi_11531_;
    if !(_e132) {
        discard;
    }
    global_6 = _e130;
    global_7 = _e128;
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
