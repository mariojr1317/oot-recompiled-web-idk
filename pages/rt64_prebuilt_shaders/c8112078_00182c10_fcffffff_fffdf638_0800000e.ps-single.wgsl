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
            let _e48 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e46.xyz);
            let _e50 = fma(0f, 0f, _e46.w);
            let _e52 = fma(2.0078433f, step(_e50, -0.50392157f), _e50);
            let _e57 = fma(2.0078433f, step(_e48.x, -0.50392157f), _e48.x);
            let _e62 = fma(2.0078433f, step(_e48.y, -0.50392157f), _e48.y);
            let _e67 = fma(2.0078433f, step(_e48.z, -0.50392157f), _e48.z);
            let _e72 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e57), _e57), fma(-2.0078433f, step(1.5039216f, _e62), _e62), fma(-2.0078433f, step(1.5039216f, _e67), _e67), fma(-2.0078433f, step(1.5039216f, _e52), _e52)).xyz);
            let _e75 = fma(2.0078433f, step(_e72.x, -0.50392157f), _e72.x);
            let _e81 = fma(2.0078433f, step(_e72.y, -0.50392157f), _e72.y);
            let _e87 = fma(2.0078433f, step(_e72.z, -0.50392157f), _e72.z);
            let _e95 = global.member[_e41].member_4;
            let _e106 = ((((_e95.xyz * _e34.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e75), _e75), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e81), _e81), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e87), _e87), 0f, 1f), f32()).xyz * (1f - _e34.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e110 = vec4<f32>(_e106.x, _e106.y, _e106.z, 1f);
            let _e116 = vec4<f32>(_e110.x, _e110.y, _e110.z, min(0.03137255f, 0.02745098f));
            let _e120 = global_1.member[_e35].member_4;
            phi_11533_ = _e116;
            if (_e120 > 0u) {
                let _e141 = (f32(((_e120 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e116, vec4<f32>((f32(((_e120 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e120 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e120 >> u32(8u)) & 255u)) * 0.003921569f), _e141), vec4(_e141));
            }
            let _e146 = phi_11533_;
            phi_11534_ = _e146;
            phi_11535_ = true;
            break;
        }
    }
    let _e148 = phi_11534_;
    let _e150 = phi_11535_;
    if !(_e150) {
        discard;
    }
    global_6 = _e148;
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
