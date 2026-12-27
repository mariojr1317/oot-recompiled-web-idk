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
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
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
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var local_2: vec2<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6812_: u32;
    var phi_6813_: u32;
    var phi_6814_: f32;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var phi_6947_: i32;
    var phi_7016_: i32;
    var local_3: bool;
    var phi_7175_: i32;
    var local_4: bool;
    var phi_7244_: i32;
    var local_5: bool;
    var phi_7403_: i32;
    var local_6: bool;
    var phi_7472_: i32;
    var local_7: bool;
    var phi_7631_: i32;
    var local_8: bool;
    var phi_7700_: i32;
    var local_9: vec4<f32>;
    var local_10: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: vec4<f32>;
    var local_14: vec4<f32>;

    let _e65 = global_7;
    let _e66 = global_8;
    let _e67 = global_9;
    let _e68 = global_10;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e66);
            let _e72 = dpdy(_e66);
            let _e76 = global_3.member[_e68].member;
            if (_e65.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e81 = global_3.member[_e68].member_2;
            let _e85 = global_1.member[_e81].member_7;
            let _e89 = global_1.member[_e81].member_8;
            let _e93 = global_1.member[_e81].member_9;
            let _e97 = global_1.member[_e81].member_10;
            let _e98 = global_3.member[_e68].member_2;
            let _e102 = global_2.member[_e98].member;
            let _e106 = global_2.member[_e98].member_1;
            let _e110 = global_2.member[_e98].member_4;
            let _e114 = global_2.member[_e98].member_6;
            switch i32(0u) {
                default: {
                    let _e118 = (_e66 * 1f);
                    let _e120 = (_e118 * vec2<f32>(_e85, _e89));
                    phi_3800_ = _e120;
                    local_2 = _e118;
                    if !(((_e114 & 2u) != 0u)) {
                        phi_3800_ = (round((_e120 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e126 = phi_3800_;
                    phi_3806_ = _e126;
                    if ((_e114 & 32u) != 0u) {
                        phi_3806_ = (_e126 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e131 = phi_3806_;
                    let _e135 = fma(_e131, _e106, ((vec2<f32>(_e93, _e97) * _e102) * vec2<f32>(-0.25f, -0.25f)));
                    let _e137 = ((_e114 & 16u) != 0u);
                    if _e137 {
                        let _e138 = _e110.xy;
                        let _e140 = (_e138 / _e106);
                        let _e143 = textureSampleGrad(global_4, global_6, (_e135 / _e138), (_e71 / _e140), (_e72 / _e140));
                        phi_6595_ = _e143;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e146 = phi_3923_;
                        let _e148 = phi_3925_;
                        let _e150 = phi_3927_;
                        local = _e148;
                        local_1 = _e146;
                        local_11 = _e148;
                        if (_e150 < select(1u, 2u, _e137)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e154 = vec2<i32>(floor(_e135));
                            let _e156 = vec2<i32>(_e110.xy);
                            let _e157 = (vec2<i32>(1i, 1i) * _e156);
                            let _e160 = (((_e154 % _e157) + _e157) % _e157);
                            let _e162 = (_e157 - vec2<i32>(1i, 1i));
                            let _e168 = (_e156.y - 1i);
                            let _e170 = (_e154 + vec2<i32>(0i, 1i));
                            let _e173 = (((_e170 % _e157) + _e157) % _e157);
                            let _e180 = (_e154 + vec2<i32>(1i, 0i));
                            let _e183 = (((_e180 % _e157) + _e157) % _e157);
                            let _e190 = (_e154 + vec2<i32>(1i, 1i));
                            let _e193 = (((_e190 % _e157) + _e157) % _e157);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e162 - _e160), _e160, (_e160 < _e156)).x, clamp(_e154.y, 0i, _e168), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(select((_e162 - _e173), _e173, (_e173 < _e156)).x, clamp(_e170.y, 0i, _e168), 0i).xy, 0i);
                            let _e208 = textureLoad(global_4, vec3<i32>(select((_e162 - _e183), _e183, (_e183 < _e156)).x, clamp(_e180.y, 0i, _e168), 0i).xy, 0i);
                            let _e211 = textureLoad(global_4, vec3<i32>(select((_e162 - _e193), _e193, (_e193 < _e156)).x, clamp(_e190.y, 0i, _e168), 0i).xy, 0i);
                            let _e213 = (_e135 - vec2<f32>(_e154));
                            let _e231 = mix((mix(_e202, _e208, vec4(_e213.x)) + ((_e205 - _e202) * _e213.y)), (mix(_e211, _e205, vec4((1f - _e213.x))) + ((_e208 - _e211) * (1f - _e213.y))), vec4(step(1f, (_e213.x + _e213.y))));
                            let _e232 = vec4((_e150 == 0u));
                            phi_3923_ = select(_e231, _e146, _e232);
                            phi_3925_ = select(_e148, _e231, _e232);
                            phi_3927_ = (_e150 + 1u);
                        }
                    }
                    if !(_e137) {
                        let _e735 = local_11;
                        phi_6579_ = _e735;
                    } else {
                        let _e240 = local;
                        let _e242 = local_1;
                        phi_6579_ = mix(_e240, _e242, vec4(fract(f32())));
                    }
                    let _e245 = phi_6579_;
                    phi_6594_ = _e245;
                    if ((_e114 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e245.x, _e245.y, _e245.z, select(0f, 1f, ((i32((round((_e245.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e262 = phi_6594_;
                    phi_6595_ = _e262;
                    break;
                }
            }
            let _e264 = phi_6595_;
            let _e265 = global_3.member[_e68].member_2;
            let _e266 = (_e265 + 1u);
            let _e270 = global_1.member[_e266].member_5;
            let _e274 = global_1.member[_e266].member_6;
            let _e278 = global_1.member[_e266].member_7;
            let _e282 = global_1.member[_e266].member_8;
            let _e286 = global_1.member[_e266].member_9;
            let _e290 = global_1.member[_e266].member_10;
            let _e294 = global_1.member[_e266].member_12;
            let _e295 = global_3.member[_e68].member_2;
            let _e296 = (_e295 + 1u);
            let _e300 = global_2.member[_e296].member;
            let _e304 = global_2.member[_e296].member_1;
            let _e308 = global_2.member[_e296].member_2;
            let _e312 = global_2.member[_e296].member_3;
            let _e316 = global_2.member[_e296].member_4;
            let _e320 = global_2.member[_e296].member_6;
            let _e325 = local_2;
            let _e326 = (_e325 * vec2<f32>(_e278, _e282));
            phi_6695_ = _e326;
            if !(((_e320 & 2u) != 0u)) {
                phi_6695_ = (round((_e326 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e332 = phi_6695_;
            phi_6708_ = _e332;
            if ((_e320 & 32u) != 0u) {
                phi_6708_ = (_e332 + vec2<f32>(0.5f, 0.5f));
            }
            let _e337 = phi_6708_;
            let _e343 = ((_e320 & 16u) != 0u);
            if _e343 {
                let _e344 = (_e71 * _e304);
                let _e345 = (_e72 * _e304);
                let _e350 = fma(0.5f, log2(max(dot(_e344, _e344), dot(_e345, _e345))), -0.25f);
                let _e352 = (_e316.z - 1f);
                let _e353 = floor(_e350);
                phi_6812_ = u32(min(_e353, _e352));
                phi_6813_ = u32(min((_e353 + 1f), _e352));
                phi_6814_ = _e350;
            } else {
                phi_6812_ = 0u;
                phi_6813_ = 0u;
                phi_6814_ = f32();
            }
            let _e360 = phi_6812_;
            let _e362 = phi_6813_;
            let _e364 = phi_6814_;
            phi_6824_ = vec4<f32>();
            phi_6826_ = vec4<f32>();
            phi_6828_ = 0u;
            loop {
                let _e367 = phi_6824_;
                let _e369 = phi_6826_;
                let _e371 = phi_6828_;
                local_9 = _e369;
                local_10 = _e367;
                local_14 = _e369;
                if (_e371 < select(1u, 2u, _e343)) {
                    let _e373 = (_e371 == 0u);
                    let _e374 = select(_e362, _e360, _e373);
                    let _e379 = vec2(f32((1u << u32((_e374 & 31u)))));
                    let _e380 = (fma(_e337, _e304, ((vec2<f32>(_e286, _e290) * _e300) * vec2<f32>(-0.25f, -0.25f))) / _e379);
                    let _e381 = (_e304 / _e379);
                    let _e383 = vec2<i32>(floor(_e380));
                    let _e395 = (fma(round((_e381.y * _e294)), 0.25f, (round((_e381.y * _e290)) * -0.25f)) + round((_e381.y - 1f)));
                    let _e397 = i32(clamp(f32(_e383.y), 0f, _e395));
                    let _e402 = i32(round((f32(_e270) * _e381.x)));
                    switch i32(0u) {
                        default: {
                            let _e405 = (_e402 != 0i);
                            local_3 = _e405;
                            local_5 = _e405;
                            local_7 = _e405;
                            if _e405 {
                                phi_6947_ = (_e383.x - (_e402 * i32(floor((f32(_e383.x) / f32(_e402))))));
                                break;
                            } else {
                                phi_6947_ = _e383.x;
                                break;
                            }
                        }
                    }
                    let _e414 = phi_6947_;
                    let _e415 = vec2<i32>(_e414, _e397);
                    let _e419 = i32(round((f32(_e274) * _e381.y)));
                    switch i32(0u) {
                        default: {
                            let _e421 = (_e419 != 0i);
                            local_4 = _e421;
                            local_6 = _e421;
                            local_8 = _e421;
                            if _e421 {
                                phi_7016_ = (_e397 - (_e419 * i32(floor((f32(_e397) / f32(_e419))))));
                                break;
                            } else {
                                phi_7016_ = _e397;
                                break;
                            }
                        }
                    }
                    let _e430 = phi_7016_;
                    let _e437 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e415.x, _e430)) & _e312) + _e308));
                    let _e438 = (_e383 + vec2<i32>(0i, 1i));
                    let _e442 = i32(clamp(f32(_e438.y), 0f, _e395));
                    switch i32(0u) {
                        default: {
                            let _e446 = local_3;
                            if _e446 {
                                phi_7175_ = (_e438.x - (_e402 * i32(floor((f32(_e438.x) / f32(_e402))))));
                                break;
                            } else {
                                phi_7175_ = _e438.x;
                                break;
                            }
                        }
                    }
                    let _e455 = phi_7175_;
                    let _e456 = vec2<i32>(_e455, _e442);
                    switch i32(0u) {
                        default: {
                            let _e459 = local_4;
                            if _e459 {
                                phi_7244_ = (_e442 - (_e419 * i32(floor((f32(_e442) / f32(_e419))))));
                                break;
                            } else {
                                phi_7244_ = _e442;
                                break;
                            }
                        }
                    }
                    let _e468 = phi_7244_;
                    let _e475 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e456.x, _e468)) & _e312) + _e308));
                    let _e476 = (_e383 + vec2<i32>(1i, 0i));
                    let _e480 = i32(clamp(f32(_e476.y), 0f, _e395));
                    switch i32(0u) {
                        default: {
                            let _e484 = local_5;
                            if _e484 {
                                phi_7403_ = (_e476.x - (_e402 * i32(floor((f32(_e476.x) / f32(_e402))))));
                                break;
                            } else {
                                phi_7403_ = _e476.x;
                                break;
                            }
                        }
                    }
                    let _e493 = phi_7403_;
                    let _e494 = vec2<i32>(_e493, _e480);
                    switch i32(0u) {
                        default: {
                            let _e497 = local_6;
                            if _e497 {
                                phi_7472_ = (_e480 - (_e419 * i32(floor((f32(_e480) / f32(_e419))))));
                                break;
                            } else {
                                phi_7472_ = _e480;
                                break;
                            }
                        }
                    }
                    let _e506 = phi_7472_;
                    let _e513 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e494.x, _e506)) & _e312) + _e308));
                    let _e514 = (_e383 + vec2<i32>(1i, 1i));
                    let _e518 = i32(clamp(f32(_e514.y), 0f, _e395));
                    switch i32(0u) {
                        default: {
                            let _e522 = local_7;
                            if _e522 {
                                phi_7631_ = (_e514.x - (_e402 * i32(floor((f32(_e514.x) / f32(_e402))))));
                                break;
                            } else {
                                phi_7631_ = _e514.x;
                                break;
                            }
                        }
                    }
                    let _e531 = phi_7631_;
                    let _e532 = vec2<i32>(_e531, _e518);
                    switch i32(0u) {
                        default: {
                            let _e535 = local_8;
                            if _e535 {
                                phi_7700_ = (_e518 - (_e419 * i32(floor((f32(_e518) / f32(_e419))))));
                                break;
                            } else {
                                phi_7700_ = _e518;
                                break;
                            }
                        }
                    }
                    let _e544 = phi_7700_;
                    let _e551 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e532.x, _e544)) & _e312) + _e308));
                    let _e552 = bitcast<i32>(_e374);
                    let _e557 = textureLoad(global_5, vec3<i32>(_e437.x, _e437.y, _e552).xy, _e552);
                    let _e562 = textureLoad(global_5, vec3<i32>(_e475.x, _e475.y, _e552).xy, _e552);
                    let _e567 = textureLoad(global_5, vec3<i32>(_e513.x, _e513.y, _e552).xy, _e552);
                    let _e572 = textureLoad(global_5, vec3<i32>(_e551.x, _e551.y, _e552).xy, _e552);
                    let _e574 = (_e380 - vec2<f32>(_e383));
                    let _e592 = mix((mix(_e557, _e567, vec4(_e574.x)) + ((_e562 - _e557) * _e574.y)), (mix(_e572, _e562, vec4((1f - _e574.x))) + ((_e567 - _e572) * (1f - _e574.y))), vec4(step(1f, (_e574.x + _e574.y))));
                    let _e593 = vec4(_e373);
                    local_12 = select(_e592, _e367, _e593);
                    local_13 = select(_e369, _e592, _e593);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e746 = local_12;
                    phi_6824_ = _e746;
                    let _e749 = local_13;
                    phi_6826_ = _e749;
                    phi_6828_ = (_e371 + 1u);
                }
            }
            if !(_e343) {
                let _e769 = local_14;
                phi_9480_ = _e769;
            } else {
                let _e601 = local_9;
                let _e603 = local_10;
                phi_9480_ = mix(_e601, _e603, vec4(fract(_e364)));
            }
            let _e606 = phi_9480_;
            let _e610 = global.member[_e76].member;
            let _e614 = global.member[_e76].member_3;
            let _e619 = global.member[_e76].member_1[0i];
            let _e621 = _e610.xyz;
            let _e625 = fma((_e606.xyz - _e621), vec3(_e619), _e264.xyz);
            let _e628 = fma(_e264.w, _e67.w, 0f);
            let _e630 = fma(2.0078433f, step(_e628, -0.50392157f), _e628);
            let _e632 = fma(-2.0078433f, step(1.5039216f, _e630), _e630);
            let _e635 = fma(2.0078433f, step(_e625.x, -1.0039216f), _e625.x);
            let _e640 = fma(2.0078433f, step(_e625.y, -1.0039216f), _e625.y);
            let _e645 = fma(2.0078433f, step(_e625.z, -1.0039216f), _e625.z);
            let _e649 = _e614.xyz;
            let _e652 = fma((_e621 - _e649), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e635), _e635), fma(-2.0078433f, step(1.0039216f, _e640), _e640), fma(-2.0078433f, step(1.0039216f, _e645), _e645), _e632).xyz, _e649);
            let _e654 = fma(_e632, _e610.w, 0f);
            let _e657 = fma(2.0078433f, step(_e652.x, -0.50392157f), _e652.x);
            let _e663 = fma(2.0078433f, step(_e652.y, -0.50392157f), _e652.y);
            let _e669 = fma(2.0078433f, step(_e652.z, -0.50392157f), _e652.z);
            let _e674 = fma(2.0078433f, step(_e654, -0.50392157f), _e654);
            let _e677 = clamp(fma(-2.0078433f, step(1.5039216f, _e674), _e674), 0f, 1f);
            let _e678 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e657), _e657), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e663), _e663), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e669), _e669), 0f, 1f), _e677);
            let _e688 = vec4<f32>(_e678.x, _e678.y, _e678.z, 0.03137255f);
            let _e692 = global_3.member[_e68].member_4;
            phi_11528_ = _e688;
            if (_e692 > 0u) {
                let _e713 = (f32(((_e692 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e688, vec4<f32>((f32(((_e692 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e692 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e692 >> u32(8u)) & 255u)) * 0.003921569f), _e713), vec4(_e713));
            }
            let _e718 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e677);
            phi_11530_ = _e718;
            phi_11531_ = true;
            break;
        }
    }
    let _e720 = phi_11529_;
    let _e722 = phi_11530_;
    let _e724 = phi_11531_;
    if !(_e724) {
        discard;
    }
    global_11 = _e722;
    global_12 = _e720;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e10 = global_11;
    let _e11 = global_12;
    return FragmentOutput(_e10, _e11);
}
