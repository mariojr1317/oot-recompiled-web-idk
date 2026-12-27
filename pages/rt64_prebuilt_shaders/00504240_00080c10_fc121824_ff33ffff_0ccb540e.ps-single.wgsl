struct type_8 {
    member: i32,
    member_1: i32,
    member_2: i32,
    member_3: i32,
    member_4: i32,
    member_5: i32,
    member_6: i32,
    member_7: f32,
    member_8: f32,
    member_9: f32,
    member_10: f32,
    member_11: f32,
    member_12: f32,
    member_13: i32,
    member_14: i32,
    member_15: u32,
}

struct type_10 {
    member: array<type_8>,
}

struct type_14 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: vec2<u32>,
    member_3: vec2<u32>,
    member_4: vec3<f32>,
    member_5: u32,
    member_6: u32,
    member_7: u32,
    member_8: array<u32, 2>,
}

struct type_16 {
    member: array<type_14>,
}

struct type_18 {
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

struct type_20 {
    member: array<type_18>,
}

@group(0) @binding(3)
var<storage> global: type_10;
@group(0) @binding(4)
var<storage> global_1: type_16;
@group(0) @binding(5)
var<storage> global_2: type_20;
@group(1) @binding(0)
var global_3: texture_2d<f32>;
@group(1) @binding(8)
var global_4: sampler;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3833_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e52 = global_5;
    let _e53 = global_6;
    let _e54 = global_7;
    let _e55 = global_8;
    switch i32(0u) {
        default: {
            let _e58 = dpdx(_e53);
            let _e59 = dpdy(_e53);
            if (_e52.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e64 = global_2.member[_e55].member_2;
            let _e68 = global.member[_e64].member_7;
            let _e72 = global.member[_e64].member_8;
            let _e76 = global.member[_e64].member_9;
            let _e80 = global.member[_e64].member_10;
            let _e81 = global_2.member[_e55].member_2;
            let _e85 = global_1.member[_e81].member;
            let _e89 = global_1.member[_e81].member_1;
            let _e93 = global_1.member[_e81].member_4;
            let _e97 = global_1.member[_e81].member_6;
            let _e99 = ((_e97 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e103 = ((_e53 * 1f) * vec2<f32>(_e68, _e72));
                    phi_3800_ = _e103;
                    if !(_e99) {
                        phi_3800_ = (round((_e103 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e109 = phi_3800_;
                    phi_3806_ = _e109;
                    if ((_e97 & 32u) != 0u) {
                        phi_3806_ = (_e109 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e114 = phi_3806_;
                    let _e118 = fma(_e114, _e89, ((vec2<f32>(_e76, _e80) * _e85) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e118;
                    if _e99 {
                        phi_3833_ = (round((_e118 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e123 = phi_3833_;
                    let _e125 = ((_e97 & 16u) != 0u);
                    if _e125 {
                        let _e126 = _e93.xy;
                        let _e128 = (_e126 / _e89);
                        let _e131 = textureSampleGrad(global_3, global_4, (_e123 / _e126), (_e58 / _e128), (_e59 / _e128));
                        phi_6595_ = _e131;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e134 = phi_3923_;
                        let _e136 = phi_3925_;
                        let _e138 = phi_3927_;
                        local = _e136;
                        local_1 = _e134;
                        local_2 = _e136;
                        if (_e138 < select(1u, 2u, _e125)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e142 = vec2<i32>(floor(_e123));
                            let _e144 = vec2<i32>(_e93.xy);
                            let _e155 = textureLoad(global_3, vec3<i32>(clamp(_e142.x, 0i, (_e144.x - 1i)), clamp(_e142.y, 0i, (_e144.y - 1i)), 0i).xy, 0i);
                            let _e156 = vec4((_e138 == 0u));
                            phi_3923_ = select(_e155, _e134, _e156);
                            phi_3925_ = select(_e136, _e155, _e156);
                            phi_3927_ = (_e138 + 1u);
                        }
                    }
                    if !(_e125) {
                        let _e269 = local_2;
                        phi_6579_ = _e269;
                    } else {
                        let _e164 = local;
                        let _e166 = local_1;
                        phi_6579_ = mix(_e164, _e166, vec4(fract(f32())));
                    }
                    let _e169 = phi_6579_;
                    phi_6594_ = _e169;
                    if ((_e97 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e169.x, _e169.y, _e169.z, select(0f, 1f, ((i32((round((_e169.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e186 = phi_6594_;
                    phi_6595_ = _e186;
                    break;
                }
            }
            let _e188 = phi_6595_;
            let _e191 = fma(_e188.xyz, _e54.xyz, vec3<f32>(0f, 0f, 0f));
            let _e194 = fma(_e188.w, _e54.w, 0f);
            let _e197 = fma(2.0078433f, step(_e191.x, -0.50392157f), _e191.x);
            let _e203 = fma(2.0078433f, step(_e191.y, -0.50392157f), _e191.y);
            let _e209 = fma(2.0078433f, step(_e191.z, -0.50392157f), _e191.z);
            let _e214 = fma(2.0078433f, step(_e194, -0.50392157f), _e194);
            let _e217 = clamp(fma(-2.0078433f, step(1.5039216f, _e214), _e214), 0f, 1f);
            let _e218 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e197), _e197), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e203), _e203), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e209), _e209), 0f, 1f), _e217);
            let _e223 = vec4<f32>(_e218.x, _e218.y, _e218.z, _e217);
            let _e227 = global_2.member[_e55].member_4;
            phi_11533_ = _e223;
            if (_e227 > 0u) {
                let _e248 = (f32(((_e227 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e223, vec4<f32>((f32(((_e227 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e227 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e227 >> u32(8u)) & 255u)) * 0.003921569f), _e248), vec4(_e248));
            }
            let _e253 = phi_11533_;
            phi_11534_ = _e253;
            phi_11535_ = true;
            break;
        }
    }
    let _e255 = phi_11534_;
    let _e257 = phi_11535_;
    if !(_e257) {
        discard;
    }
    global_9 = _e255;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e9 = global_9;
    return _e9;
}
