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

    let _e33 = global_2;
    let _e34 = global_5;
    switch i32(0u) {
        default: {
            let _e40 = global_1.member[_e34].member;
            if (_e33.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e45 = global.member[_e40].member;
            let _e47 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e45.xyz);
            let _e49 = fma(0f, 0f, _e45.w);
            let _e52 = fma(2.0078433f, step(_e47.x, -0.50392157f), _e47.x);
            let _e58 = fma(2.0078433f, step(_e47.y, -0.50392157f), _e47.y);
            let _e64 = fma(2.0078433f, step(_e47.z, -0.50392157f), _e47.z);
            let _e69 = fma(2.0078433f, step(_e49, -0.50392157f), _e49);
            let _e77 = global.member[_e40].member_5[3i];
            if (clamp(fma(-2.0078433f, step(1.5039216f, _e69), _e69), 0f, 1f) < _e77) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e52), _e52), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e58), _e58), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e64), _e64), 0f, 1f), 1f);
            let _e85 = vec4<f32>(_e79.x, _e79.y, _e79.z, min(0.03137255f, 0.02745098f));
            let _e89 = global_1.member[_e34].member_4;
            phi_11528_ = _e85;
            if (_e89 > 0u) {
                let _e110 = (f32(((_e89 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e85, vec4<f32>((f32(((_e89 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e89 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e89 >> u32(8u)) & 255u)) * 0.003921569f), _e110), vec4(_e110));
            }
            let _e115 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e115;
            phi_11531_ = true;
            break;
        }
    }
    let _e117 = phi_11529_;
    let _e119 = phi_11530_;
    let _e121 = phi_11531_;
    if !(_e121) {
        discard;
    }
    global_6 = _e119;
    global_7 = _e117;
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
