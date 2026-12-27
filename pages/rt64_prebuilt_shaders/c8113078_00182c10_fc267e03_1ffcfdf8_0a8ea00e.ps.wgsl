enable dual_source_blending;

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

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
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
var<private> global_13: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e62 = global_8;
    let _e63 = global_9;
    let _e64 = global_10;
    let _e65 = global_11;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_3.member[_e65].member_2;
            let _e82 = global_1.member[_e78].member_7;
            let _e86 = global_1.member[_e78].member_8;
            let _e90 = global_1.member[_e78].member_9;
            let _e94 = global_1.member[_e78].member_10;
            let _e95 = global_3.member[_e65].member_2;
            let _e99 = global_2.member[_e95].member;
            let _e103 = global_2.member[_e95].member_1;
            let _e107 = global_2.member[_e95].member_4;
            let _e111 = global_2.member[_e95].member_6;
            switch i32(0u) {
                default: {
                    let _e115 = (_e63 * 1f);
                    let _e117 = (_e115 * vec2<f32>(_e82, _e86));
                    phi_3800_ = _e117;
                    local_2 = _e115;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3800_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3800_;
                    phi_3806_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3806_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3806_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_6, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6595_ = _e140;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e143 = phi_3923_;
                        let _e145 = phi_3925_;
                        let _e147 = phi_3927_;
                        local = _e145;
                        local_1 = _e143;
                        local_5 = _e145;
                        if (_e147 < select(1u, 2u, _e134)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e151 = vec2<i32>(floor(_e132));
                            let _e153 = vec2<i32>(_e107.xy);
                            let _e154 = (vec2<i32>(1i, 1i) * _e153);
                            let _e157 = (((_e151 % _e154) + _e154) % _e154);
                            let _e159 = (_e154 - vec2<i32>(1i, 1i));
                            let _e161 = select((_e159 - _e157), _e157, (_e157 < _e153));
                            let _e165 = ((((_e151 + vec2<i32>(0i, 1i)) % _e154) + _e154) % _e154);
                            let _e168 = select((_e159 - _e165), _e165, (_e165 < _e153));
                            let _e172 = ((((_e151 + vec2<i32>(1i, 0i)) % _e154) + _e154) % _e154);
                            let _e175 = select((_e159 - _e172), _e172, (_e172 < _e153));
                            let _e179 = ((((_e151 + vec2<i32>(1i, 1i)) % _e154) + _e154) % _e154);
                            let _e182 = select((_e159 - _e179), _e179, (_e179 < _e153));
                            let _e187 = textureLoad(global_4, vec3<i32>(_e161.x, _e161.y, 0i).xy, 0i);
                            let _e192 = textureLoad(global_4, vec3<i32>(_e168.x, _e168.y, 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(_e175.x, _e175.y, 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(_e182.x, _e182.y, 0i).xy, 0i);
                            let _e204 = (_e132 - vec2<f32>(_e151));
                            let _e222 = mix((mix(_e187, _e197, vec4(_e204.x)) + ((_e192 - _e187) * _e204.y)), (mix(_e202, _e192, vec4((1f - _e204.x))) + ((_e197 - _e202) * (1f - _e204.y))), vec4(step(1f, (_e204.x + _e204.y))));
                            let _e223 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e222, _e143, _e223);
                            phi_3925_ = select(_e145, _e222, _e223);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e539 = local_5;
                        phi_6579_ = _e539;
                    } else {
                        let _e231 = local;
                        let _e233 = local_1;
                        phi_6579_ = mix(_e231, _e233, vec4(fract(f32())));
                    }
                    let _e236 = phi_6579_;
                    phi_6595_ = _e236;
                    break;
                }
            }
            let _e238 = phi_6595_;
            let _e239 = global_3.member[_e65].member_2;
            let _e240 = (_e239 + 1u);
            let _e244 = global_1.member[_e240].member_7;
            let _e248 = global_1.member[_e240].member_8;
            let _e252 = global_1.member[_e240].member_9;
            let _e256 = global_1.member[_e240].member_10;
            let _e257 = global_3.member[_e65].member_2;
            let _e258 = (_e257 + 1u);
            let _e262 = global_2.member[_e258].member;
            let _e266 = global_2.member[_e258].member_1;
            let _e270 = global_2.member[_e258].member_4;
            let _e274 = global_2.member[_e258].member_6;
            switch i32(0u) {
                default: {
                    let _e280 = local_2;
                    let _e281 = (_e280 * vec2<f32>(_e244, _e248));
                    phi_6695_ = _e281;
                    if !(((_e274 & 2u) != 0u)) {
                        phi_6695_ = (round((_e281 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e287 = phi_6695_;
                    phi_6708_ = _e287;
                    if ((_e274 & 32u) != 0u) {
                        phi_6708_ = (_e287 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e292 = phi_6708_;
                    let _e296 = fma(_e292, _e266, ((vec2<f32>(_e252, _e256) * _e262) * vec2<f32>(-0.25f, -0.25f)));
                    let _e298 = ((_e274 & 16u) != 0u);
                    if _e298 {
                        let _e299 = _e270.xy;
                        let _e301 = (_e299 / _e266);
                        let _e304 = textureSampleGrad(global_5, global_7, (_e296 / _e299), (_e68 / _e301), (_e69 / _e301));
                        phi_9496_ = _e304;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e307 = phi_6824_;
                        let _e309 = phi_6826_;
                        let _e311 = phi_6828_;
                        local_3 = _e309;
                        local_4 = _e307;
                        local_6 = _e309;
                        if (_e311 < select(1u, 2u, _e298)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e315 = vec2<i32>(floor(_e296));
                            let _e317 = vec2<i32>(_e270.xy);
                            let _e318 = (vec2<i32>(2i, 2i) * _e317);
                            let _e321 = (((_e315 % _e318) + _e318) % _e318);
                            let _e323 = (_e318 - vec2<i32>(1i, 1i));
                            let _e325 = select((_e323 - _e321), _e321, (_e321 < _e317));
                            let _e329 = ((((_e315 + vec2<i32>(0i, 1i)) % _e318) + _e318) % _e318);
                            let _e332 = select((_e323 - _e329), _e329, (_e329 < _e317));
                            let _e336 = ((((_e315 + vec2<i32>(1i, 0i)) % _e318) + _e318) % _e318);
                            let _e339 = select((_e323 - _e336), _e336, (_e336 < _e317));
                            let _e343 = ((((_e315 + vec2<i32>(1i, 1i)) % _e318) + _e318) % _e318);
                            let _e346 = select((_e323 - _e343), _e343, (_e343 < _e317));
                            let _e351 = textureLoad(global_5, vec3<i32>(_e325.x, _e325.y, 0i).xy, 0i);
                            let _e356 = textureLoad(global_5, vec3<i32>(_e332.x, _e332.y, 0i).xy, 0i);
                            let _e361 = textureLoad(global_5, vec3<i32>(_e339.x, _e339.y, 0i).xy, 0i);
                            let _e366 = textureLoad(global_5, vec3<i32>(_e346.x, _e346.y, 0i).xy, 0i);
                            let _e368 = (_e296 - vec2<f32>(_e315));
                            let _e386 = mix((mix(_e351, _e361, vec4(_e368.x)) + ((_e356 - _e351) * _e368.y)), (mix(_e366, _e356, vec4((1f - _e368.x))) + ((_e361 - _e366) * (1f - _e368.y))), vec4(step(1f, (_e368.x + _e368.y))));
                            let _e387 = vec4((_e311 == 0u));
                            phi_6824_ = select(_e386, _e307, _e387);
                            phi_6826_ = select(_e309, _e386, _e387);
                            phi_6828_ = (_e311 + 1u);
                        }
                    }
                    if !(_e298) {
                        let _e551 = local_6;
                        phi_9480_ = _e551;
                    } else {
                        let _e395 = local_3;
                        let _e397 = local_4;
                        phi_9480_ = mix(_e395, _e397, vec4(fract(f32())));
                    }
                    let _e400 = phi_9480_;
                    phi_9496_ = _e400;
                    break;
                }
            }
            let _e402 = phi_9496_;
            let _e406 = global.member[_e73].member;
            let _e410 = global.member[_e73].member_3;
            let _e412 = _e238.xyz;
            let _e416 = fma((_e402.xyz - _e412), vec3(_e410.w), _e412);
            let _e417 = fma(0f, 0f, 1f);
            let _e419 = fma(2.0078433f, step(_e417, -0.50392157f), _e417);
            let _e421 = fma(-2.0078433f, step(1.5039216f, _e419), _e419);
            let _e424 = fma(2.0078433f, step(_e416.x, -0.50392157f), _e416.x);
            let _e429 = fma(2.0078433f, step(_e416.y, -0.50392157f), _e416.y);
            let _e434 = fma(2.0078433f, step(_e416.z, -0.50392157f), _e416.z);
            let _e440 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e424), _e424), fma(-2.0078433f, step(1.5039216f, _e429), _e429), fma(-2.0078433f, step(1.5039216f, _e434), _e434), _e421).xyz, _e406.xyz, vec3<f32>(0f, 0f, 0f));
            let _e441 = fma(0f, 0f, _e421);
            let _e444 = fma(2.0078433f, step(_e440.x, -0.50392157f), _e440.x);
            let _e450 = fma(2.0078433f, step(_e440.y, -0.50392157f), _e440.y);
            let _e456 = fma(2.0078433f, step(_e440.z, -0.50392157f), _e440.z);
            let _e461 = fma(2.0078433f, step(_e441, -0.50392157f), _e441);
            let _e466 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e461), _e461), 0f, 1f));
            if (_e466 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e471 = global.member[_e73].member_4;
            let _e482 = ((((_e471.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e444), _e444), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e450), _e450), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f), _e461).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e486 = vec4<f32>(_e482.x, _e482.y, _e482.z, 1f);
            let _e492 = vec4<f32>(_e486.x, _e486.y, _e486.z, min(_e466, 0.02745098f));
            let _e496 = global_3.member[_e65].member_4;
            phi_11528_ = _e492;
            if (_e496 > 0u) {
                let _e517 = (f32(((_e496 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e492, vec4<f32>((f32(((_e496 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e496 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e496 >> u32(8u)) & 255u)) * 0.003921569f), _e517), vec4(_e517));
            }
            let _e522 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e522;
            phi_11531_ = true;
            break;
        }
    }
    let _e524 = phi_11529_;
    let _e526 = phi_11530_;
    let _e528 = phi_11531_;
    if !(_e528) {
        discard;
    }
    global_12 = _e526;
    global_13 = _e524;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e10 = global_12;
    let _e11 = global_13;
    return FragmentOutput(_e10, _e11);
}
