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

    let _e32 = global_2;
    let _e33 = global_5;
    switch i32(0u) {
        default: {
            let _e39 = global_1.member[_e33].member;
            if (_e32.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e44 = global.member[_e39].member;
            let _e46 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e44.xyz);
            let _e48 = fma(0f, 0f, _e44.w);
            let _e51 = fma(2.0078433f, step(_e46.x, -0.50392157f), _e46.x);
            let _e57 = fma(2.0078433f, step(_e46.y, -0.50392157f), _e46.y);
            let _e63 = fma(2.0078433f, step(_e46.z, -0.50392157f), _e46.z);
            let _e68 = fma(2.0078433f, step(_e48, -0.50392157f), _e48);
            let _e71 = clamp(fma(-2.0078433f, step(1.5039216f, _e68), _e68), 0f, 1f);
            let _e76 = global.member[_e39].member_5[3i];
            if (_e71 < _e76) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e51), _e51), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e57), _e57), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e63), _e63), 0f, 1f), _e71);
            let _e88 = vec4<f32>(_e78.x, _e78.y, _e78.z, 0f);
            let _e92 = global_1.member[_e33].member_4;
            phi_11528_ = _e88;
            if (_e92 > 0u) {
                let _e113 = (f32(((_e92 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e88, vec4<f32>((f32(((_e92 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e92 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e92 >> u32(8u)) & 255u)) * 0.003921569f), _e113), vec4(_e113));
            }
            let _e118 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e71);
            phi_11530_ = _e118;
            phi_11531_ = true;
            break;
        }
    }
    let _e120 = phi_11529_;
    let _e122 = phi_11530_;
    let _e124 = phi_11531_;
    if !(_e124) {
        discard;
    }
    global_6 = _e122;
    global_7 = _e120;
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
