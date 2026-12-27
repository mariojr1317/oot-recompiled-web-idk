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
    let _e54 = global_9;
    switch i32(0u) {
        default: {
            let _e57 = dpdx(_e53);
            let _e58 = dpdy(_e53);
            let _e62 = global_3.member[_e54].member;
            if (_e52.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e67 = global_3.member[_e54].member_2;
            let _e71 = global_1.member[_e67].member_7;
            let _e75 = global_1.member[_e67].member_8;
            let _e79 = global_1.member[_e67].member_9;
            let _e83 = global_1.member[_e67].member_10;
            let _e84 = global_3.member[_e54].member_2;
            let _e88 = global_2.member[_e84].member;
            let _e92 = global_2.member[_e84].member_1;
            let _e96 = global_2.member[_e84].member_4;
            let _e100 = global_2.member[_e84].member_6;
            switch i32(0u) {
                default: {
                    let _e106 = ((_e53 * 1f) * vec2<f32>(_e71, _e75));
                    phi_3800_ = _e106;
                    if !(((_e100 & 2u) != 0u)) {
                        phi_3800_ = (round((_e106 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e112 = phi_3800_;
                    phi_3806_ = _e112;
                    if ((_e100 & 32u) != 0u) {
                        phi_3806_ = (_e112 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e117 = phi_3806_;
                    let _e121 = fma(_e117, _e92, ((vec2<f32>(_e79, _e83) * _e88) * vec2<f32>(-0.25f, -0.25f)));
                    let _e123 = ((_e100 & 16u) != 0u);
                    if _e123 {
                        let _e124 = _e96.xy;
                        let _e126 = (_e124 / _e92);
                        let _e129 = textureSampleGrad(global_4, global_5, (_e121 / _e124), (_e57 / _e126), (_e58 / _e126));
                        phi_6595_ = _e129;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e132 = phi_3923_;
                        let _e134 = phi_3925_;
                        let _e136 = phi_3927_;
                        local = _e134;
                        local_1 = _e132;
                        local_2 = _e134;
                        if (_e136 < select(1u, 2u, _e123)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e140 = vec2<i32>(floor(_e121));
                            let _e142 = vec2<i32>(_e96.xy);
                            let _e143 = (vec2<i32>(1i, 1i) * _e142);
                            let _e146 = (((_e140 % _e143) + _e143) % _e143);
                            let _e148 = (_e143 - vec2<i32>(1i, 1i));
                            let _e150 = select((_e148 - _e146), _e146, (_e146 < _e142));
                            let _e154 = ((((_e140 + vec2<i32>(0i, 1i)) % _e143) + _e143) % _e143);
                            let _e157 = select((_e148 - _e154), _e154, (_e154 < _e142));
                            let _e161 = ((((_e140 + vec2<i32>(1i, 0i)) % _e143) + _e143) % _e143);
                            let _e164 = select((_e148 - _e161), _e161, (_e161 < _e142));
                            let _e168 = ((((_e140 + vec2<i32>(1i, 1i)) % _e143) + _e143) % _e143);
                            let _e171 = select((_e148 - _e168), _e168, (_e168 < _e142));
                            let _e176 = textureLoad(global_4, vec3<i32>(_e150.x, _e150.y, 0i).xy, 0i);
                            let _e181 = textureLoad(global_4, vec3<i32>(_e157.x, _e157.y, 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(_e164.x, _e164.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e171.x, _e171.y, 0i).xy, 0i);
                            let _e193 = (_e121 - vec2<f32>(_e140));
                            let _e211 = mix((mix(_e176, _e186, vec4(_e193.x)) + ((_e181 - _e176) * _e193.y)), (mix(_e191, _e181, vec4((1f - _e193.x))) + ((_e186 - _e191) * (1f - _e193.y))), vec4(step(1f, (_e193.x + _e193.y))));
                            let _e212 = vec4((_e136 == 0u));
                            phi_3923_ = select(_e211, _e132, _e212);
                            phi_3925_ = select(_e134, _e211, _e212);
                            phi_3927_ = (_e136 + 1u);
                        }
                    }
                    if !(_e123) {
                        let _e315 = local_2;
                        phi_6579_ = _e315;
                    } else {
                        let _e220 = local;
                        let _e222 = local_1;
                        phi_6579_ = mix(_e220, _e222, vec4(fract(f32())));
                    }
                    let _e225 = phi_6579_;
                    phi_6595_ = _e225;
                    break;
                }
            }
            let _e227 = phi_6595_;
            let _e231 = global.member[_e62].member;
            let _e235 = global.member[_e62].member_3;
            let _e237 = _e235.xyz;
            let _e240 = fma((_e231.xyz - _e237), _e227.xyz, _e237);
            let _e241 = fma(0f, 0f, 1f);
            let _e244 = fma(2.0078433f, step(_e240.x, -0.50392157f), _e240.x);
            let _e250 = fma(2.0078433f, step(_e240.y, -0.50392157f), _e240.y);
            let _e256 = fma(2.0078433f, step(_e240.z, -0.50392157f), _e240.z);
            let _e261 = fma(2.0078433f, step(_e241, -0.50392157f), _e241);
            let _e264 = clamp(fma(-2.0078433f, step(1.5039216f, _e261), _e261), 0f, 1f);
            let _e265 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e244), _e244), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e250), _e250), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e256), _e256), 0f, 1f), _e264);
            let _e270 = vec4<f32>(_e265.x, _e265.y, _e265.z, _e264);
            let _e274 = global_3.member[_e54].member_4;
            phi_11533_ = _e270;
            if (_e274 > 0u) {
                let _e295 = (f32(((_e274 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e270, vec4<f32>((f32(((_e274 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e274 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e274 >> u32(8u)) & 255u)) * 0.003921569f), _e295), vec4(_e295));
            }
            let _e300 = phi_11533_;
            phi_11534_ = _e300;
            phi_11535_ = true;
            break;
        }
    }
    let _e302 = phi_11534_;
    let _e304 = phi_11535_;
    if !(_e304) {
        discard;
    }
    global_10 = _e302;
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
