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

@group(0) @binding(2)
var<storage> global: type_11;
@group(0) @binding(5)
var<storage> global_1: type_15;
var<private> global_2: vec4<f32>;
var<private> global_3: vec2<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: u32;
var<private> global_6: vec4<f32>;

fn function_() {
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;

    let _e33 = global_2;
    let _e34 = global_4;
    let _e35 = global_5;
    switch i32(0u) {
        default: {
            let _e41 = global_1.member[_e35].member;
            if (_e33.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e46 = global.member[_e41].member;
            let _e49 = fma(_e34.xyz, _e46.xyz, vec3<f32>(0f, 0f, 0f));
            let _e52 = fma(_e34.w, _e46.w, 0f);
            let _e54 = fma(2.0078433f, step(_e52, -0.50392157f), _e52);
            let _e59 = fma(2.0078433f, step(_e49.x, -0.50392157f), _e49.x);
            let _e64 = fma(2.0078433f, step(_e49.y, -0.50392157f), _e49.y);
            let _e69 = fma(2.0078433f, step(_e49.z, -0.50392157f), _e49.z);
            let _e74 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e59), _e59), fma(-2.0078433f, step(1.5039216f, _e64), _e64), fma(-2.0078433f, step(1.5039216f, _e69), _e69), fma(-2.0078433f, step(1.5039216f, _e54), _e54)).xyz);
            let _e77 = fma(2.0078433f, step(_e74.x, -0.50392157f), _e74.x);
            let _e83 = fma(2.0078433f, step(_e74.y, -0.50392157f), _e74.y);
            let _e89 = fma(2.0078433f, step(_e74.z, -0.50392157f), _e74.z);
            let _e97 = global.member[_e41].member_4;
            let _e107 = ((((_e97.xyz * _e34.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e77), _e77), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e83), _e83), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e89), _e89), 0f, 1f), f32()).xyz * (1f - _e34.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e111 = vec4<f32>(_e107.x, _e107.y, _e107.z, 1f);
            let _e117 = vec4<f32>(_e111.x, _e111.y, _e111.z, min(0.03137255f, 0.02745098f));
            let _e121 = global_1.member[_e35].member_4;
            phi_11533_ = _e117;
            if (_e121 > 0u) {
                let _e142 = (f32(((_e121 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e117, vec4<f32>((f32(((_e121 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e121 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e121 >> u32(8u)) & 255u)) * 0.003921569f), _e142), vec4(_e142));
            }
            let _e147 = phi_11533_;
            phi_11534_ = _e147;
            phi_11535_ = true;
            break;
        }
    }
    let _e149 = phi_11534_;
    let _e151 = phi_11535_;
    if !(_e151) {
        discard;
    }
    global_6 = _e149;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_2 = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
    let _e9 = global_6;
    return _e9;
}
