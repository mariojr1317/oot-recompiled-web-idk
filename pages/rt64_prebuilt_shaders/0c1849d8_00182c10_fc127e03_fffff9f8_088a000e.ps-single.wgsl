struct type_10 {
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

struct type_12 {
    member: array<type_10>,
}

struct type_14 {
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

struct type_16 {
    member: array<type_14>,
}

struct type_20 {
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

struct type_22 {
    member: array<type_20>,
}

struct type_24 {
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

struct type_26 {
    member: array<type_24>,
}

@group(0) @binding(2)
var<storage> global: type_12;
@group(0) @binding(3)
var<storage> global_1: type_16;
@group(0) @binding(4)
var<storage> global_2: type_22;
@group(0) @binding(5)
var<storage> global_3: type_26;
@group(1) @binding(0)
var global_4: texture_2d<f32>;
@group(1) @binding(8)
var global_5: sampler;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e52 = global_6;
    let _e53 = global_7;
    let _e54 = global_8;
    let _e55 = global_9;
    switch i32(0u) {
        default: {
            let _e58 = dpdx(_e53);
            let _e59 = dpdy(_e53);
            let _e63 = global_3.member[_e55].member;
            if (_e52.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e68 = global_3.member[_e55].member_2;
            let _e72 = global_1.member[_e68].member_7;
            let _e76 = global_1.member[_e68].member_8;
            let _e80 = global_1.member[_e68].member_9;
            let _e84 = global_1.member[_e68].member_10;
            let _e85 = global_3.member[_e55].member_2;
            let _e89 = global_2.member[_e85].member;
            let _e93 = global_2.member[_e85].member_1;
            let _e97 = global_2.member[_e85].member_4;
            let _e101 = global_2.member[_e85].member_6;
            switch i32(0u) {
                default: {
                    let _e107 = ((_e53 * 1f) * vec2<f32>(_e72, _e76));
                    phi_3800_ = _e107;
                    if !(((_e101 & 2u) != 0u)) {
                        phi_3800_ = (round((_e107 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e113 = phi_3800_;
                    phi_3806_ = _e113;
                    if ((_e101 & 32u) != 0u) {
                        phi_3806_ = (_e113 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e118 = phi_3806_;
                    let _e122 = fma(_e118, _e93, ((vec2<f32>(_e80, _e84) * _e89) * vec2<f32>(-0.25f, -0.25f)));
                    let _e124 = ((_e101 & 16u) != 0u);
                    if _e124 {
                        let _e125 = _e97.xy;
                        let _e127 = (_e125 / _e93);
                        let _e130 = textureSampleGrad(global_4, global_5, (_e122 / _e125), (_e58 / _e127), (_e59 / _e127));
                        phi_6595_ = _e130;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e133 = phi_3923_;
                        let _e135 = phi_3925_;
                        let _e137 = phi_3927_;
                        local = _e135;
                        local_1 = _e133;
                        local_2 = _e135;
                        if (_e137 < select(1u, 2u, _e124)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e141 = vec2<i32>(floor(_e122));
                            let _e143 = vec2<i32>(_e97.xy);
                            let _e144 = (vec2<i32>(1i, 1i) * _e143);
                            let _e147 = (((_e141 % _e144) + _e144) % _e144);
                            let _e149 = (_e144 - vec2<i32>(1i, 1i));
                            let _e151 = select((_e149 - _e147), _e147, (_e147 < _e143));
                            let _e155 = ((((_e141 + vec2<i32>(0i, 1i)) % _e144) + _e144) % _e144);
                            let _e158 = select((_e149 - _e155), _e155, (_e155 < _e143));
                            let _e162 = ((((_e141 + vec2<i32>(1i, 0i)) % _e144) + _e144) % _e144);
                            let _e165 = select((_e149 - _e162), _e162, (_e162 < _e143));
                            let _e169 = ((((_e141 + vec2<i32>(1i, 1i)) % _e144) + _e144) % _e144);
                            let _e172 = select((_e149 - _e169), _e169, (_e169 < _e143));
                            let _e177 = textureLoad(global_4, vec3<i32>(_e151.x, _e151.y, 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(_e158.x, _e158.y, 0i).xy, 0i);
                            let _e187 = textureLoad(global_4, vec3<i32>(_e165.x, _e165.y, 0i).xy, 0i);
                            let _e192 = textureLoad(global_4, vec3<i32>(_e172.x, _e172.y, 0i).xy, 0i);
                            let _e194 = (_e122 - vec2<f32>(_e141));
                            let _e212 = mix((mix(_e177, _e187, vec4(_e194.x)) + ((_e182 - _e177) * _e194.y)), (mix(_e192, _e182, vec4((1f - _e194.x))) + ((_e187 - _e192) * (1f - _e194.y))), vec4(step(1f, (_e194.x + _e194.y))));
                            let _e213 = vec4((_e137 == 0u));
                            phi_3923_ = select(_e212, _e133, _e213);
                            phi_3925_ = select(_e135, _e212, _e213);
                            phi_3927_ = (_e137 + 1u);
                        }
                    }
                    if !(_e124) {
                        let _e335 = local_2;
                        phi_6579_ = _e335;
                    } else {
                        let _e221 = local;
                        let _e223 = local_1;
                        phi_6579_ = mix(_e221, _e223, vec4(fract(f32())));
                    }
                    let _e226 = phi_6579_;
                    phi_6595_ = _e226;
                    break;
                }
            }
            let _e228 = phi_6595_;
            let _e232 = global.member[_e63].member;
            let _e235 = fma(_e228.xyz, _e54.xyz, vec3<f32>(0f, 0f, 0f));
            let _e237 = fma(0f, 0f, _e54.w);
            let _e239 = fma(2.0078433f, step(_e237, -0.50392157f), _e237);
            let _e241 = fma(-2.0078433f, step(1.5039216f, _e239), _e239);
            let _e244 = fma(2.0078433f, step(_e235.x, -0.50392157f), _e235.x);
            let _e249 = fma(2.0078433f, step(_e235.y, -0.50392157f), _e235.y);
            let _e254 = fma(2.0078433f, step(_e235.z, -0.50392157f), _e235.z);
            let _e260 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e244), _e244), fma(-2.0078433f, step(1.5039216f, _e249), _e249), fma(-2.0078433f, step(1.5039216f, _e254), _e254), _e241).xyz, _e232.xyz, vec3<f32>(0f, 0f, 0f));
            let _e261 = fma(0f, 0f, _e241);
            let _e264 = fma(2.0078433f, step(_e260.x, -0.50392157f), _e260.x);
            let _e270 = fma(2.0078433f, step(_e260.y, -0.50392157f), _e260.y);
            let _e276 = fma(2.0078433f, step(_e260.z, -0.50392157f), _e260.z);
            let _e281 = fma(2.0078433f, step(_e261, -0.50392157f), _e261);
            let _e284 = clamp(fma(-2.0078433f, step(1.5039216f, _e281), _e281), 0f, 1f);
            let _e285 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e264), _e264), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e270), _e270), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e276), _e276), 0f, 1f), _e284);
            let _e290 = vec4<f32>(_e285.x, _e285.y, _e285.z, _e284);
            let _e294 = global_3.member[_e55].member_4;
            phi_11533_ = _e290;
            if (_e294 > 0u) {
                let _e315 = (f32(((_e294 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e290, vec4<f32>((f32(((_e294 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e294 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e294 >> u32(8u)) & 255u)) * 0.003921569f), _e315), vec4(_e315));
            }
            let _e320 = phi_11533_;
            phi_11534_ = _e320;
            phi_11535_ = true;
            break;
        }
    }
    let _e322 = phi_11534_;
    let _e324 = phi_11535_;
    if !(_e324) {
        discard;
    }
    global_10 = _e322;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e9 = global_10;
    return _e9;
}
