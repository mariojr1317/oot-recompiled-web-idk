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

    let _e28 = global_2;
    let _e29 = global_5;
    switch i32(0u) {
        default: {
            let _e35 = global_1.member[_e29].member;
            if (_e28.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e40 = global.member[_e35].member;
            let _e42 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e40.xyz);
            let _e44 = fma(0f, 0f, _e40.w);
            let _e47 = fma(2.0078433f, step(_e42.x, -0.50392157f), _e42.x);
            let _e53 = fma(2.0078433f, step(_e42.y, -0.50392157f), _e42.y);
            let _e59 = fma(2.0078433f, step(_e42.z, -0.50392157f), _e42.z);
            let _e64 = fma(2.0078433f, step(_e44, -0.50392157f), _e44);
            let _e67 = clamp(fma(-2.0078433f, step(1.5039216f, _e64), _e64), 0f, 1f);
            let _e68 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e47), _e47), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e53), _e53), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e59), _e59), 0f, 1f), _e67);
            let _e73 = vec4<f32>(_e68.x, _e68.y, _e68.z, _e67);
            let _e77 = global_1.member[_e29].member_4;
            phi_11533_ = _e73;
            if (_e77 > 0u) {
                let _e98 = (f32(((_e77 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e73, vec4<f32>((f32(((_e77 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e77 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e77 >> u32(8u)) & 255u)) * 0.003921569f), _e98), vec4(_e98));
            }
            let _e103 = phi_11533_;
            phi_11534_ = _e103;
            phi_11535_ = true;
            break;
        }
    }
    let _e105 = phi_11534_;
    let _e107 = phi_11535_;
    if !(_e107) {
        discard;
    }
    global_6 = _e105;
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
