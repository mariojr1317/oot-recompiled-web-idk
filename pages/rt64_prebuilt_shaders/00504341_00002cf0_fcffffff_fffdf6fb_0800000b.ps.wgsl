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

    let _e31 = global_2;
    let _e32 = global_5;
    switch i32(0u) {
        default: {
            let _e38 = global_1.member[_e32].member;
            if (_e31.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e43 = global.member[_e38].member;
            let _e45 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e43.xyz);
            let _e47 = fma(0f, 0f, _e43.w);
            let _e50 = fma(2.0078433f, step(_e45.x, -0.50392157f), _e45.x);
            let _e56 = fma(2.0078433f, step(_e45.y, -0.50392157f), _e45.y);
            let _e62 = fma(2.0078433f, step(_e45.z, -0.50392157f), _e45.z);
            let _e67 = fma(2.0078433f, step(_e47, -0.50392157f), _e47);
            let _e70 = clamp(fma(-2.0078433f, step(1.5039216f, _e67), _e67), 0f, 1f);
            let _e75 = global.member[_e38].member_5[3i];
            if (_e70 < _e75) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e50), _e50), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e56), _e56), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e62), _e62), 0f, 1f), _e70);
            let _e87 = vec4<f32>(_e77.x, _e77.y, _e77.z, 0f);
            let _e91 = global_1.member[_e32].member_4;
            phi_11528_ = _e87;
            if (_e91 > 0u) {
                let _e112 = (f32(((_e91 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e87, vec4<f32>((f32(((_e91 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e91 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e91 >> u32(8u)) & 255u)) * 0.003921569f), _e112), vec4(_e112));
            }
            let _e117 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e70);
            phi_11530_ = _e117;
            phi_11531_ = true;
            break;
        }
    }
    let _e119 = phi_11529_;
    let _e121 = phi_11530_;
    let _e123 = phi_11531_;
    if !(_e123) {
        discard;
    }
    global_6 = _e121;
    global_7 = _e119;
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
