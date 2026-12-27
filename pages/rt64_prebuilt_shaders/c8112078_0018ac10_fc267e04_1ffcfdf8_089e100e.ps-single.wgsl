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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;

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
    var local_2: vec2<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_10;
    let _e63 = global_11;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e61);
            let _e67 = dpdy(_e61);
            let _e71 = global_3.member[_e63].member;
            if (_e60.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_7;
            let _e84 = global_1.member[_e76].member_8;
            let _e88 = global_1.member[_e76].member_9;
            let _e92 = global_1.member[_e76].member_10;
            let _e93 = global_3.member[_e63].member_2;
            let _e97 = global_2.member[_e93].member;
            let _e101 = global_2.member[_e93].member_1;
            let _e105 = global_2.member[_e93].member_4;
            let _e109 = global_2.member[_e93].member_6;
            switch i32(0u) {
                default: {
                    let _e113 = (_e61 * 1f);
                    let _e115 = (_e113 * vec2<f32>(_e80, _e84));
                    phi_3800_ = _e115;
                    local_2 = _e113;
                    if !(((_e109 & 2u) != 0u)) {
                        phi_3800_ = (round((_e115 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e121 = phi_3800_;
                    phi_3806_ = _e121;
                    if ((_e109 & 32u) != 0u) {
                        phi_3806_ = (_e121 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e126 = phi_3806_;
                    let _e130 = fma(_e126, _e101, ((vec2<f32>(_e88, _e92) * _e97) * vec2<f32>(-0.25f, -0.25f)));
                    let _e132 = ((_e109 & 16u) != 0u);
                    if _e132 {
                        let _e133 = _e105.xy;
                        let _e135 = (_e133 / _e101);
                        let _e138 = textureSampleGrad(global_4, global_6, (_e130 / _e133), (_e66 / _e135), (_e67 / _e135));
                        phi_6595_ = _e138;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e141 = phi_3923_;
                        let _e143 = phi_3925_;
                        let _e145 = phi_3927_;
                        local = _e143;
                        local_1 = _e141;
                        local_5 = _e143;
                        if (_e145 < select(1u, 2u, _e132)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e149 = vec2<i32>(floor(_e130));
                            let _e151 = vec2<i32>(_e105.xy);
                            let _e152 = (vec2<i32>(1i, 1i) * _e151);
                            let _e155 = (((_e149 % _e152) + _e152) % _e152);
                            let _e157 = (_e152 - vec2<i32>(1i, 1i));
                            let _e163 = (_e151.y - 1i);
                            let _e165 = (_e149 + vec2<i32>(0i, 1i));
                            let _e168 = (((_e165 % _e152) + _e152) % _e152);
                            let _e175 = (_e149 + vec2<i32>(1i, 0i));
                            let _e178 = (((_e175 % _e152) + _e152) % _e152);
                            let _e185 = (_e149 + vec2<i32>(1i, 1i));
                            let _e188 = (((_e185 % _e152) + _e152) % _e152);
                            let _e197 = textureLoad(global_4, vec3<i32>(select((_e157 - _e155), _e155, (_e155 < _e151)).x, clamp(_e149.y, 0i, _e163), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e157 - _e168), _e168, (_e168 < _e151)).x, clamp(_e165.y, 0i, _e163), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e157 - _e178), _e178, (_e178 < _e151)).x, clamp(_e175.y, 0i, _e163), 0i).xy, 0i);
                            let _e206 = textureLoad(global_4, vec3<i32>(select((_e157 - _e188), _e188, (_e188 < _e151)).x, clamp(_e185.y, 0i, _e163), 0i).xy, 0i);
                            let _e208 = (_e130 - vec2<f32>(_e149));
                            let _e226 = mix((mix(_e197, _e203, vec4(_e208.x)) + ((_e200 - _e197) * _e208.y)), (mix(_e206, _e200, vec4((1f - _e208.x))) + ((_e203 - _e206) * (1f - _e208.y))), vec4(step(1f, (_e208.x + _e208.y))));
                            let _e227 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e226, _e141, _e227);
                            phi_3925_ = select(_e143, _e226, _e227);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e529 = local_5;
                        phi_6579_ = _e529;
                    } else {
                        let _e235 = local;
                        let _e237 = local_1;
                        phi_6579_ = mix(_e235, _e237, vec4(fract(f32())));
                    }
                    let _e240 = phi_6579_;
                    phi_6595_ = _e240;
                    break;
                }
            }
            let _e242 = phi_6595_;
            let _e243 = global_3.member[_e63].member_2;
            let _e244 = (_e243 + 1u);
            let _e248 = global_1.member[_e244].member_7;
            let _e252 = global_1.member[_e244].member_8;
            let _e256 = global_1.member[_e244].member_9;
            let _e260 = global_1.member[_e244].member_10;
            let _e261 = global_3.member[_e63].member_2;
            let _e262 = (_e261 + 1u);
            let _e266 = global_2.member[_e262].member;
            let _e270 = global_2.member[_e262].member_1;
            let _e274 = global_2.member[_e262].member_4;
            let _e278 = global_2.member[_e262].member_6;
            switch i32(0u) {
                default: {
                    let _e284 = local_2;
                    let _e285 = (_e284 * vec2<f32>(_e248, _e252));
                    phi_6695_ = _e285;
                    if !(((_e278 & 2u) != 0u)) {
                        phi_6695_ = (round((_e285 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e291 = phi_6695_;
                    phi_6708_ = _e291;
                    if ((_e278 & 32u) != 0u) {
                        phi_6708_ = (_e291 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e296 = phi_6708_;
                    let _e300 = fma(_e296, _e270, ((vec2<f32>(_e256, _e260) * _e266) * vec2<f32>(-0.25f, -0.25f)));
                    let _e302 = ((_e278 & 16u) != 0u);
                    if _e302 {
                        let _e303 = _e274.xy;
                        let _e305 = (_e303 / _e270);
                        let _e308 = textureSampleGrad(global_5, global_7, (_e300 / _e303), (_e66 / _e305), (_e67 / _e305));
                        phi_9496_ = _e308;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e311 = phi_6824_;
                        let _e313 = phi_6826_;
                        let _e315 = phi_6828_;
                        local_3 = _e313;
                        local_4 = _e311;
                        local_6 = _e313;
                        if (_e315 < select(1u, 2u, _e302)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e319 = vec2<i32>(floor(_e300));
                            let _e321 = vec2<i32>(_e274.xy);
                            let _e322 = (vec2<i32>(1i, 1i) * _e321);
                            let _e325 = (((_e319 % _e322) + _e322) % _e322);
                            let _e327 = (_e322 - vec2<i32>(1i, 1i));
                            let _e329 = select((_e327 - _e325), _e325, (_e325 < _e321));
                            let _e333 = ((((_e319 + vec2<i32>(0i, 1i)) % _e322) + _e322) % _e322);
                            let _e336 = select((_e327 - _e333), _e333, (_e333 < _e321));
                            let _e340 = ((((_e319 + vec2<i32>(1i, 0i)) % _e322) + _e322) % _e322);
                            let _e343 = select((_e327 - _e340), _e340, (_e340 < _e321));
                            let _e347 = ((((_e319 + vec2<i32>(1i, 1i)) % _e322) + _e322) % _e322);
                            let _e350 = select((_e327 - _e347), _e347, (_e347 < _e321));
                            let _e355 = textureLoad(global_5, vec3<i32>(_e329.x, _e329.y, 0i).xy, 0i);
                            let _e360 = textureLoad(global_5, vec3<i32>(_e336.x, _e336.y, 0i).xy, 0i);
                            let _e365 = textureLoad(global_5, vec3<i32>(_e343.x, _e343.y, 0i).xy, 0i);
                            let _e370 = textureLoad(global_5, vec3<i32>(_e350.x, _e350.y, 0i).xy, 0i);
                            let _e372 = (_e300 - vec2<f32>(_e319));
                            let _e390 = mix((mix(_e355, _e365, vec4(_e372.x)) + ((_e360 - _e355) * _e372.y)), (mix(_e370, _e360, vec4((1f - _e372.x))) + ((_e365 - _e370) * (1f - _e372.y))), vec4(step(1f, (_e372.x + _e372.y))));
                            let _e391 = vec4((_e315 == 0u));
                            phi_6824_ = select(_e390, _e311, _e391);
                            phi_6826_ = select(_e313, _e390, _e391);
                            phi_6828_ = (_e315 + 1u);
                        }
                    }
                    if !(_e302) {
                        let _e541 = local_6;
                        phi_9480_ = _e541;
                    } else {
                        let _e399 = local_3;
                        let _e401 = local_4;
                        phi_9480_ = mix(_e399, _e401, vec4(fract(f32())));
                    }
                    let _e404 = phi_9480_;
                    phi_9496_ = _e404;
                    break;
                }
            }
            let _e406 = phi_9496_;
            let _e410 = global.member[_e71].member_3;
            let _e412 = _e242.xyz;
            let _e416 = fma((_e406.xyz - _e412), vec3(_e410.w), _e412);
            let _e417 = fma(0f, 0f, 1f);
            let _e419 = fma(2.0078433f, step(_e417, -0.50392157f), _e417);
            let _e424 = fma(2.0078433f, step(_e416.x, -0.50392157f), _e416.x);
            let _e429 = fma(2.0078433f, step(_e416.y, -0.50392157f), _e416.y);
            let _e434 = fma(2.0078433f, step(_e416.z, -0.50392157f), _e416.z);
            let _e440 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e424), _e424), fma(-2.0078433f, step(1.5039216f, _e429), _e429), fma(-2.0078433f, step(1.5039216f, _e434), _e434), fma(-2.0078433f, step(1.5039216f, _e419), _e419)).xyz, _e62.xyz, vec3<f32>(0f, 0f, 0f));
            let _e443 = fma(2.0078433f, step(_e440.x, -0.50392157f), _e440.x);
            let _e449 = fma(2.0078433f, step(_e440.y, -0.50392157f), _e440.y);
            let _e455 = fma(2.0078433f, step(_e440.z, -0.50392157f), _e440.z);
            let _e463 = global.member[_e71].member_4;
            let _e474 = ((((_e463.xyz * _e62.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e443), _e443), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e449), _e449), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e455), _e455), 0f, 1f), f32()).xyz * (1f - _e62.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e478 = vec4<f32>(_e474.x, _e474.y, _e474.z, 1f);
            let _e484 = vec4<f32>(_e478.x, _e478.y, _e478.z, min(0.03137255f, 0.02745098f));
            let _e488 = global_3.member[_e63].member_4;
            phi_11533_ = _e484;
            if (_e488 > 0u) {
                let _e509 = (f32(((_e488 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e484, vec4<f32>((f32(((_e488 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e488 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e488 >> u32(8u)) & 255u)) * 0.003921569f), _e509), vec4(_e509));
            }
            let _e514 = phi_11533_;
            phi_11534_ = _e514;
            phi_11535_ = true;
            break;
        }
    }
    let _e516 = phi_11534_;
    let _e518 = phi_11535_;
    if !(_e518) {
        discard;
    }
    global_12 = _e516;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e9 = global_12;
    return _e9;
}
