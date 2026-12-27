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
    var phi_6594_: vec4<f32>;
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
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_11;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_2;
            let _e79 = global_1.member[_e75].member_7;
            let _e83 = global_1.member[_e75].member_8;
            let _e87 = global_1.member[_e75].member_9;
            let _e91 = global_1.member[_e75].member_10;
            let _e92 = global_3.member[_e62].member_2;
            let _e96 = global_2.member[_e92].member;
            let _e100 = global_2.member[_e92].member_1;
            let _e104 = global_2.member[_e92].member_4;
            let _e108 = global_2.member[_e92].member_6;
            switch i32(0u) {
                default: {
                    let _e112 = (_e61 * 1f);
                    let _e114 = (_e112 * vec2<f32>(_e79, _e83));
                    phi_3800_ = _e114;
                    local_2 = _e112;
                    if !(((_e108 & 2u) != 0u)) {
                        phi_3800_ = (round((_e114 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e120 = phi_3800_;
                    phi_3806_ = _e120;
                    if ((_e108 & 32u) != 0u) {
                        phi_3806_ = (_e120 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e125 = phi_3806_;
                    let _e129 = fma(_e125, _e100, ((vec2<f32>(_e87, _e91) * _e96) * vec2<f32>(-0.25f, -0.25f)));
                    let _e131 = ((_e108 & 16u) != 0u);
                    if _e131 {
                        let _e132 = _e104.xy;
                        let _e134 = (_e132 / _e100);
                        let _e137 = textureSampleGrad(global_4, global_6, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
                        phi_6595_ = _e137;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e140 = phi_3923_;
                        let _e142 = phi_3925_;
                        let _e144 = phi_3927_;
                        local = _e142;
                        local_1 = _e140;
                        local_5 = _e142;
                        if (_e144 < select(1u, 2u, _e131)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e148 = vec2<i32>(floor(_e129));
                            let _e150 = vec2<i32>(_e104.xy);
                            let _e153 = (_e150.x - 1i);
                            let _e157 = (_e150.y - 1i);
                            let _e159 = (_e148 + vec2<i32>(0i, 1i));
                            let _e164 = (_e148 + vec2<i32>(1i, 0i));
                            let _e169 = (_e148 + vec2<i32>(1i, 1i));
                            let _e176 = textureLoad(global_4, vec3<i32>(clamp(_e148.x, 0i, _e153), clamp(_e148.y, 0i, _e157), 0i).xy, 0i);
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e159.x, 0i, _e153), clamp(_e159.y, 0i, _e157), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e153), clamp(_e164.y, 0i, _e157), 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(clamp(_e169.x, 0i, _e153), clamp(_e169.y, 0i, _e157), 0i).xy, 0i);
                            let _e187 = (_e129 - vec2<f32>(_e148));
                            let _e205 = mix((mix(_e176, _e182, vec4(_e187.x)) + ((_e179 - _e176) * _e187.y)), (mix(_e185, _e179, vec4((1f - _e187.x))) + ((_e182 - _e185) * (1f - _e187.y))), vec4(step(1f, (_e187.x + _e187.y))));
                            let _e206 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e205, _e140, _e206);
                            phi_3925_ = select(_e142, _e205, _e206);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e549 = local_5;
                        phi_6579_ = _e549;
                    } else {
                        let _e214 = local;
                        let _e216 = local_1;
                        phi_6579_ = mix(_e214, _e216, vec4(fract(f32())));
                    }
                    let _e219 = phi_6579_;
                    phi_6594_ = _e219;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e219.x, _e219.y, _e219.z, select(0f, 1f, ((i32((round((_e219.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e236 = phi_6594_;
                    phi_6595_ = _e236;
                    break;
                }
            }
            let _e238 = phi_6595_;
            let _e239 = global_3.member[_e62].member_2;
            let _e240 = (_e239 + 1u);
            let _e244 = global_1.member[_e240].member_7;
            let _e248 = global_1.member[_e240].member_8;
            let _e252 = global_1.member[_e240].member_9;
            let _e256 = global_1.member[_e240].member_10;
            let _e257 = global_3.member[_e62].member_2;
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
                        let _e304 = textureSampleGrad(global_5, global_7, (_e296 / _e299), (_e65 / _e301), (_e66 / _e301));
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
                            let _e318 = (vec2<i32>(1i, 1i) * _e317);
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
                        let _e562 = local_6;
                        phi_9480_ = _e562;
                    } else {
                        let _e395 = local_3;
                        let _e397 = local_4;
                        phi_9480_ = mix(_e395, _e397, vec4(fract(f32())));
                    }
                    let _e400 = phi_9480_;
                    phi_9495_ = _e400;
                    if ((_e274 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e400.x, _e400.y, _e400.z, select(0f, 1f, ((i32((round((_e400.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e417 = phi_9495_;
                    phi_9496_ = _e417;
                    break;
                }
            }
            let _e419 = phi_9496_;
            let _e423 = global.member[_e70].member;
            let _e427 = global.member[_e70].member_3;
            let _e432 = global.member[_e70].member_1[0i];
            let _e434 = _e238.xyz;
            let _e437 = fma((_e419.xyz - _e434), vec3(_e432), _e434);
            let _e441 = fma((_e419.w - 1f), _e432, _e238.w);
            let _e443 = fma(2.0078433f, step(_e441, -0.50392157f), _e441);
            let _e445 = fma(-2.0078433f, step(1.5039216f, _e443), _e443);
            let _e448 = fma(2.0078433f, step(_e437.x, -1.0039216f), _e437.x);
            let _e453 = fma(2.0078433f, step(_e437.y, -1.0039216f), _e437.y);
            let _e458 = fma(2.0078433f, step(_e437.z, -1.0039216f), _e437.z);
            let _e463 = _e427.xyz;
            let _e466 = fma((_e423.xyz - _e463), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e448), _e448), fma(-2.0078433f, step(1.0039216f, _e453), _e453), fma(-2.0078433f, step(1.0039216f, _e458), _e458), _e445).xyz, _e463);
            let _e468 = fma(_e445, _e423.w, 0f);
            let _e471 = fma(2.0078433f, step(_e466.x, -0.50392157f), _e466.x);
            let _e477 = fma(2.0078433f, step(_e466.y, -0.50392157f), _e466.y);
            let _e483 = fma(2.0078433f, step(_e466.z, -0.50392157f), _e466.z);
            let _e488 = fma(2.0078433f, step(_e468, -0.50392157f), _e468);
            let _e491 = clamp(fma(-2.0078433f, step(1.5039216f, _e488), _e488), 0f, 1f);
            let _e492 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e471), _e471), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e477), _e477), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e483), _e483), 0f, 1f), _e491);
            let _e502 = vec4<f32>(_e492.x, _e492.y, _e492.z, 0f);
            let _e506 = global_3.member[_e62].member_4;
            phi_11528_ = _e502;
            if (_e506 > 0u) {
                let _e527 = (f32(((_e506 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e502, vec4<f32>((f32(((_e506 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(8u)) & 255u)) * 0.003921569f), _e527), vec4(_e527));
            }
            let _e532 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e491);
            phi_11530_ = _e532;
            phi_11531_ = true;
            break;
        }
    }
    let _e534 = phi_11529_;
    let _e536 = phi_11530_;
    let _e538 = phi_11531_;
    if !(_e538) {
        discard;
    }
    global_12 = _e536;
    global_13 = _e534;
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
