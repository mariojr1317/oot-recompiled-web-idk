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

    let _e32 = global_2;
    let _e33 = global_5;
    switch i32(0u) {
        default: {
            let _e39 = global_1.member[_e33].member;
            if (_e32.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e44 = global.member[_e39].member;
            let _e48 = global.member[_e39].member_3;
            let _e51 = fma(_e48.xyz, _e44.xyz, vec3<f32>(0f, 0f, 0f));
            let _e54 = fma(2.0078433f, step(_e51.x, -0.50392157f), _e51.x);
            let _e59 = fma(2.0078433f, step(_e51.y, -0.50392157f), _e51.y);
            let _e64 = fma(2.0078433f, step(_e51.z, -0.50392157f), _e51.z);
            let _e69 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e54), _e54), fma(-2.0078433f, step(1.5039216f, _e59), _e59), fma(-2.0078433f, step(1.5039216f, _e64), _e64), f32()).xyz);
            let _e72 = fma(2.0078433f, step(_e69.x, -0.50392157f), _e69.x);
            let _e78 = fma(2.0078433f, step(_e69.y, -0.50392157f), _e69.y);
            let _e84 = fma(2.0078433f, step(_e69.z, -0.50392157f), _e69.z);
            let _e88 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e72), _e72), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e78), _e78), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e84), _e84), 0f, 1f), 1f);
            let _e94 = vec4<f32>(_e88.x, _e88.y, _e88.z, min(0.03137255f, 0.02745098f));
            let _e98 = global_1.member[_e33].member_4;
            phi_11533_ = _e94;
            if (_e98 > 0u) {
                let _e119 = (f32(((_e98 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e94, vec4<f32>((f32(((_e98 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e98 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e98 >> u32(8u)) & 255u)) * 0.003921569f), _e119), vec4(_e119));
            }
            let _e124 = phi_11533_;
            phi_11534_ = _e124;
            phi_11535_ = true;
            break;
        }
    }
    let _e126 = phi_11534_;
    let _e128 = phi_11535_;
    if !(_e128) {
        discard;
    }
    global_6 = _e126;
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
