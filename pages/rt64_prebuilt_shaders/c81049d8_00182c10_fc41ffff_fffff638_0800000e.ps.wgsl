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
    let _e34 = global_4;
    let _e35 = global_5;
    switch i32(0u) {
        default: {
            let _e41 = global_1.member[_e35].member;
            if (_e33.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e46 = global.member[_e41].member;
            let _e49 = fma(_e34.xyz, _e46.xyz, vec3<f32>(0f, 0f, 0f));
            let _e51 = fma(0f, 0f, _e46.w);
            let _e53 = fma(2.0078433f, step(_e51, -0.50392157f), _e51);
            let _e55 = fma(-2.0078433f, step(1.5039216f, _e53), _e53);
            let _e58 = fma(2.0078433f, step(_e49.x, -0.50392157f), _e49.x);
            let _e63 = fma(2.0078433f, step(_e49.y, -0.50392157f), _e49.y);
            let _e68 = fma(2.0078433f, step(_e49.z, -0.50392157f), _e49.z);
            let _e73 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e58), _e58), fma(-2.0078433f, step(1.5039216f, _e63), _e63), fma(-2.0078433f, step(1.5039216f, _e68), _e68), _e55).xyz);
            let _e74 = fma(0f, 0f, _e55);
            let _e77 = fma(2.0078433f, step(_e73.x, -0.50392157f), _e73.x);
            let _e83 = fma(2.0078433f, step(_e73.y, -0.50392157f), _e73.y);
            let _e89 = fma(2.0078433f, step(_e73.z, -0.50392157f), _e73.z);
            let _e94 = fma(2.0078433f, step(_e74, -0.50392157f), _e74);
            let _e98 = clamp(fma(-2.0078433f, step(1.5039216f, _e94), _e94), 0f, 1f);
            let _e102 = global.member[_e41].member_4;
            let _e113 = ((((_e102.xyz * _e34.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e77), _e77), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e83), _e83), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e89), _e89), 0f, 1f), _e94).xyz * (1f - _e34.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e117 = vec4<f32>(_e113.x, _e113.y, _e113.z, _e98);
            let _e127 = vec4<f32>(_e117.x, _e117.y, _e117.z, 0.03137255f);
            let _e131 = global_1.member[_e35].member_4;
            phi_11528_ = _e127;
            if (_e131 > 0u) {
                let _e152 = (f32(((_e131 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e127, vec4<f32>((f32(((_e131 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e131 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e131 >> u32(8u)) & 255u)) * 0.003921569f), _e152), vec4(_e152));
            }
            let _e157 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e98);
            phi_11530_ = _e157;
            phi_11531_ = true;
            break;
        }
    }
    let _e159 = phi_11529_;
    let _e161 = phi_11530_;
    let _e163 = phi_11531_;
    if !(_e163) {
        discard;
    }
    global_6 = _e161;
    global_7 = _e159;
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
