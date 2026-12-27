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
            let _e51 = fma(_e36.xyz, _e48.xyz, vec3<f32>(0f, 0f, 0f));
            let _e54 = fma(_e36.w, _e48.w, 0f);
            let _e56 = fma(2.0078433f, step(_e54, -0.50392157f), _e54);
            let _e61 = fma(2.0078433f, step(_e51.x, -0.50392157f), _e51.x);
            let _e66 = fma(2.0078433f, step(_e51.y, -0.50392157f), _e51.y);
            let _e71 = fma(2.0078433f, step(_e51.z, -0.50392157f), _e51.z);
            let _e76 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e61), _e61), fma(-2.0078433f, step(1.5039216f, _e66), _e66), fma(-2.0078433f, step(1.5039216f, _e71), _e71), fma(-2.0078433f, step(1.5039216f, _e56), _e56)).xyz);
            let _e79 = fma(2.0078433f, step(_e76.x, -0.50392157f), _e76.x);
            let _e85 = fma(2.0078433f, step(_e76.y, -0.50392157f), _e76.y);
            let _e91 = fma(2.0078433f, step(_e76.z, -0.50392157f), _e76.z);
            let _e99 = global.member[_e43].member_4;
            let _e109 = ((((_e99.xyz * _e36.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e79), _e79), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e85), _e85), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e91), _e91), 0f, 1f), f32()).xyz * (1f - _e36.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e113 = vec4<f32>(_e109.x, _e109.y, _e109.z, 1f);
            let _e119 = vec4<f32>(_e113.x, _e113.y, _e113.z, min(0.03137255f, 0.02745098f));
            let _e123 = global_1.member[_e37].member_4;
            phi_11528_ = _e119;
            if (_e123 > 0u) {
                let _e144 = (f32(((_e123 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e119, vec4<f32>((f32(((_e123 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e123 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e123 >> u32(8u)) & 255u)) * 0.003921569f), _e144), vec4(_e144));
            }
            let _e149 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e149;
            phi_11531_ = true;
            break;
        }
    }
    let _e151 = phi_11529_;
    let _e153 = phi_11530_;
    let _e155 = phi_11531_;
    if !(_e155) {
        discard;
    }
    global_6 = _e153;
    global_7 = _e151;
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
