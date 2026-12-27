struct type_7 {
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

struct type_9 {
    member: array<type_7>,
}

@group(0) @binding(5)
var<storage> global: type_9;
var<private> global_1: vec4<f32>;
var<private> global_2: vec2<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: u32;
var<private> global_5: vec4<f32>;

fn function_() {
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;

    let _e25 = global_1;
    let _e26 = global_3;
    let _e27 = global_4;
    switch i32(0u) {
        default: {
            if (_e25.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e32 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e26.xyz);
            let _e34 = fma(0f, 0f, _e26.w);
            let _e37 = fma(2.0078433f, step(_e32.x, -0.50392157f), _e32.x);
            let _e43 = fma(2.0078433f, step(_e32.y, -0.50392157f), _e32.y);
            let _e49 = fma(2.0078433f, step(_e32.z, -0.50392157f), _e32.z);
            let _e54 = fma(2.0078433f, step(_e34, -0.50392157f), _e34);
            let _e57 = clamp(fma(-2.0078433f, step(1.5039216f, _e54), _e54), 0f, 1f);
            let _e58 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e37), _e37), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e43), _e43), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e49), _e49), 0f, 1f), _e57);
            let _e63 = vec4<f32>(_e58.x, _e58.y, _e58.z, _e57);
            let _e67 = global.member[_e27].member_4;
            phi_11533_ = _e63;
            if (_e67 > 0u) {
                let _e88 = (f32(((_e67 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e63, vec4<f32>((f32(((_e67 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e67 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e67 >> u32(8u)) & 255u)) * 0.003921569f), _e88), vec4(_e88));
            }
            let _e93 = phi_11533_;
            phi_11534_ = _e93;
            phi_11535_ = true;
            break;
        }
    }
    let _e95 = phi_11534_;
    let _e97 = phi_11535_;
    if !(_e97) {
        discard;
    }
    global_5 = _e95;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_1 = param;
    global_2 = param_1;
    global_3 = param_2;
    global_4 = param_3;
    function_();
    let _e9 = global_5;
    return _e9;
}
