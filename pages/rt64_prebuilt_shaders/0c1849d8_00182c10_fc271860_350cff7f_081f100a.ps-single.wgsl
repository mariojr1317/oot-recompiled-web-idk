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
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;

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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: vec4<f32>;
    var local_14: vec4<f32>;

    let _e62 = global_7;
    let _e63 = global_8;
    let _e64 = global_9;
    let _e65 = global_10;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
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
                        local_11 = _e145;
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
                            let _e165 = (_e153.y - 1i);
                            let _e167 = (_e151 + vec2<i32>(0i, 1i));
                            let _e170 = (((_e167 % _e154) + _e154) % _e154);
                            let _e177 = (_e151 + vec2<i32>(1i, 0i));
                            let _e180 = (((_e177 % _e154) + _e154) % _e154);
                            let _e187 = (_e151 + vec2<i32>(1i, 1i));
                            let _e190 = (((_e187 % _e154) + _e154) % _e154);
                            let _e199 = textureLoad(global_4, vec3<i32>(select((_e159 - _e157), _e157, (_e157 < _e153)).x, clamp(_e151.y, 0i, _e165), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e159 - _e170), _e170, (_e170 < _e153)).x, clamp(_e167.y, 0i, _e165), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(select((_e159 - _e180), _e180, (_e180 < _e153)).x, clamp(_e177.y, 0i, _e165), 0i).xy, 0i);
                            let _e208 = textureLoad(global_4, vec3<i32>(select((_e159 - _e190), _e190, (_e190 < _e153)).x, clamp(_e187.y, 0i, _e165), 0i).xy, 0i);
                            let _e210 = (_e132 - vec2<f32>(_e151));
                            let _e228 = mix((mix(_e199, _e205, vec4(_e210.x)) + ((_e202 - _e199) * _e210.y)), (mix(_e208, _e202, vec4((1f - _e210.x))) + ((_e205 - _e208) * (1f - _e210.y))), vec4(step(1f, (_e210.x + _e210.y))));
                            let _e229 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e228, _e143, _e229);
                            phi_3925_ = select(_e145, _e228, _e229);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e725 = local_11;
                        phi_6579_ = _e725;
                    } else {
                        let _e237 = local;
                        let _e239 = local_1;
                        phi_6579_ = mix(_e237, _e239, vec4(fract(f32())));
                    }
                    let _e242 = phi_6579_;
                    phi_6594_ = _e242;
                    if ((_e111 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e242.x, _e242.y, _e242.z, select(0f, 1f, ((i32((round((_e242.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e259 = phi_6594_;
                    phi_6595_ = _e259;
                    break;
                }
            }
            let _e261 = phi_6595_;
            let _e262 = global_3.member[_e65].member_2;
            let _e263 = (_e262 + 1u);
            let _e267 = global_1.member[_e263].member_5;
            let _e271 = global_1.member[_e263].member_6;
            let _e275 = global_1.member[_e263].member_7;
            let _e279 = global_1.member[_e263].member_8;
            let _e283 = global_1.member[_e263].member_9;
            let _e287 = global_1.member[_e263].member_10;
            let _e291 = global_1.member[_e263].member_12;
            let _e292 = global_3.member[_e65].member_2;
            let _e293 = (_e292 + 1u);
            let _e297 = global_2.member[_e293].member;
            let _e301 = global_2.member[_e293].member_1;
            let _e305 = global_2.member[_e293].member_2;
            let _e309 = global_2.member[_e293].member_3;
            let _e313 = global_2.member[_e293].member_4;
            let _e317 = global_2.member[_e293].member_6;
            let _e322 = local_2;
            let _e323 = (_e322 * vec2<f32>(_e275, _e279));
            phi_6695_ = _e323;
            if !(((_e317 & 2u) != 0u)) {
                phi_6695_ = (round((_e323 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e329 = phi_6695_;
            phi_6708_ = _e329;
            if ((_e317 & 32u) != 0u) {
                phi_6708_ = (_e329 + vec2<f32>(0.5f, 0.5f));
            }
            let _e334 = phi_6708_;
            let _e340 = ((_e317 & 16u) != 0u);
            if _e340 {
                let _e341 = (_e68 * _e301);
                let _e342 = (_e69 * _e301);
                let _e347 = fma(0.5f, log2(max(dot(_e341, _e341), dot(_e342, _e342))), -0.25f);
                let _e349 = (_e313.z - 1f);
                let _e350 = floor(_e347);
                phi_6812_ = u32(min(_e350, _e349));
                phi_6813_ = u32(min((_e350 + 1f), _e349));
                phi_6814_ = _e347;
            } else {
                phi_6812_ = 0u;
                phi_6813_ = 0u;
                phi_6814_ = f32();
            }
            let _e357 = phi_6812_;
            let _e359 = phi_6813_;
            let _e361 = phi_6814_;
            phi_6824_ = vec4<f32>();
            phi_6826_ = vec4<f32>();
            phi_6828_ = 0u;
            loop {
                let _e364 = phi_6824_;
                let _e366 = phi_6826_;
                let _e368 = phi_6828_;
                local_9 = _e366;
                local_10 = _e364;
                local_14 = _e366;
                if (_e368 < select(1u, 2u, _e340)) {
                    let _e370 = (_e368 == 0u);
                    let _e371 = select(_e359, _e357, _e370);
                    let _e376 = vec2(f32((1u << u32((_e371 & 31u)))));
                    let _e377 = (fma(_e334, _e301, ((vec2<f32>(_e283, _e287) * _e297) * vec2<f32>(-0.25f, -0.25f))) / _e376);
                    let _e378 = (_e301 / _e376);
                    let _e380 = vec2<i32>(floor(_e377));
                    let _e392 = (fma(round((_e378.y * _e291)), 0.25f, (round((_e378.y * _e287)) * -0.25f)) + round((_e378.y - 1f)));
                    let _e394 = i32(clamp(f32(_e380.y), 0f, _e392));
                    let _e399 = i32(round((f32(_e267) * _e378.x)));
                    switch i32(0u) {
                        default: {
                            let _e402 = (_e399 != 0i);
                            local_3 = _e402;
                            local_5 = _e402;
                            local_7 = _e402;
                            if _e402 {
                                phi_6947_ = (_e380.x - (_e399 * i32(floor((f32(_e380.x) / f32(_e399))))));
                                break;
                            } else {
                                phi_6947_ = _e380.x;
                                break;
                            }
                        }
                    }
                    let _e411 = phi_6947_;
                    let _e412 = vec2<i32>(_e411, _e394);
                    let _e416 = i32(round((f32(_e271) * _e378.y)));
                    switch i32(0u) {
                        default: {
                            let _e418 = (_e416 != 0i);
                            local_4 = _e418;
                            local_6 = _e418;
                            local_8 = _e418;
                            if _e418 {
                                phi_7016_ = (_e394 - (_e416 * i32(floor((f32(_e394) / f32(_e416))))));
                                break;
                            } else {
                                phi_7016_ = _e394;
                                break;
                            }
                        }
                    }
                    let _e427 = phi_7016_;
                    let _e434 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e412.x, _e427)) & _e309) + _e305));
                    let _e435 = (_e380 + vec2<i32>(0i, 1i));
                    let _e439 = i32(clamp(f32(_e435.y), 0f, _e392));
                    switch i32(0u) {
                        default: {
                            let _e443 = local_3;
                            if _e443 {
                                phi_7175_ = (_e435.x - (_e399 * i32(floor((f32(_e435.x) / f32(_e399))))));
                                break;
                            } else {
                                phi_7175_ = _e435.x;
                                break;
                            }
                        }
                    }
                    let _e452 = phi_7175_;
                    let _e453 = vec2<i32>(_e452, _e439);
                    switch i32(0u) {
                        default: {
                            let _e456 = local_4;
                            if _e456 {
                                phi_7244_ = (_e439 - (_e416 * i32(floor((f32(_e439) / f32(_e416))))));
                                break;
                            } else {
                                phi_7244_ = _e439;
                                break;
                            }
                        }
                    }
                    let _e465 = phi_7244_;
                    let _e472 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e453.x, _e465)) & _e309) + _e305));
                    let _e473 = (_e380 + vec2<i32>(1i, 0i));
                    let _e477 = i32(clamp(f32(_e473.y), 0f, _e392));
                    switch i32(0u) {
                        default: {
                            let _e481 = local_5;
                            if _e481 {
                                phi_7403_ = (_e473.x - (_e399 * i32(floor((f32(_e473.x) / f32(_e399))))));
                                break;
                            } else {
                                phi_7403_ = _e473.x;
                                break;
                            }
                        }
                    }
                    let _e490 = phi_7403_;
                    let _e491 = vec2<i32>(_e490, _e477);
                    switch i32(0u) {
                        default: {
                            let _e494 = local_6;
                            if _e494 {
                                phi_7472_ = (_e477 - (_e416 * i32(floor((f32(_e477) / f32(_e416))))));
                                break;
                            } else {
                                phi_7472_ = _e477;
                                break;
                            }
                        }
                    }
                    let _e503 = phi_7472_;
                    let _e510 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e491.x, _e503)) & _e309) + _e305));
                    let _e511 = (_e380 + vec2<i32>(1i, 1i));
                    let _e515 = i32(clamp(f32(_e511.y), 0f, _e392));
                    switch i32(0u) {
                        default: {
                            let _e519 = local_7;
                            if _e519 {
                                phi_7631_ = (_e511.x - (_e399 * i32(floor((f32(_e511.x) / f32(_e399))))));
                                break;
                            } else {
                                phi_7631_ = _e511.x;
                                break;
                            }
                        }
                    }
                    let _e528 = phi_7631_;
                    let _e529 = vec2<i32>(_e528, _e515);
                    switch i32(0u) {
                        default: {
                            let _e532 = local_8;
                            if _e532 {
                                phi_7700_ = (_e515 - (_e416 * i32(floor((f32(_e515) / f32(_e416))))));
                                break;
                            } else {
                                phi_7700_ = _e515;
                                break;
                            }
                        }
                    }
                    let _e541 = phi_7700_;
                    let _e548 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e529.x, _e541)) & _e309) + _e305));
                    let _e549 = bitcast<i32>(_e371);
                    let _e554 = textureLoad(global_5, vec3<i32>(_e434.x, _e434.y, _e549).xy, _e549);
                    let _e559 = textureLoad(global_5, vec3<i32>(_e472.x, _e472.y, _e549).xy, _e549);
                    let _e564 = textureLoad(global_5, vec3<i32>(_e510.x, _e510.y, _e549).xy, _e549);
                    let _e569 = textureLoad(global_5, vec3<i32>(_e548.x, _e548.y, _e549).xy, _e549);
                    let _e571 = (_e377 - vec2<f32>(_e380));
                    let _e589 = mix((mix(_e554, _e564, vec4(_e571.x)) + ((_e559 - _e554) * _e571.y)), (mix(_e569, _e559, vec4((1f - _e571.x))) + ((_e564 - _e569) * (1f - _e571.y))), vec4(step(1f, (_e571.x + _e571.y))));
                    let _e590 = vec4(_e370);
                    local_12 = select(_e589, _e364, _e590);
                    local_13 = select(_e366, _e589, _e590);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e736 = local_12;
                    phi_6824_ = _e736;
                    let _e739 = local_13;
                    phi_6826_ = _e739;
                    phi_6828_ = (_e368 + 1u);
                }
            }
            if !(_e340) {
                let _e759 = local_14;
                phi_9480_ = _e759;
            } else {
                let _e598 = local_9;
                let _e600 = local_10;
                phi_9480_ = mix(_e598, _e600, vec4(fract(_e361)));
            }
            let _e603 = phi_9480_;
            let _e607 = global.member[_e73].member;
            let _e611 = global.member[_e73].member_3;
            let _e616 = global.member[_e73].member_1[0i];
            let _e618 = _e607.xyz;
            let _e622 = fma((_e603.xyz - _e618), vec3(_e616), _e261.xyz);
            let _e625 = fma(_e261.w, _e64.w, 0f);
            let _e627 = fma(2.0078433f, step(_e625, -0.50392157f), _e625);
            let _e629 = fma(-2.0078433f, step(1.5039216f, _e627), _e627);
            let _e632 = fma(2.0078433f, step(_e622.x, -1.0039216f), _e622.x);
            let _e637 = fma(2.0078433f, step(_e622.y, -1.0039216f), _e622.y);
            let _e642 = fma(2.0078433f, step(_e622.z, -1.0039216f), _e622.z);
            let _e646 = _e611.xyz;
            let _e649 = fma((_e618 - _e646), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e632), _e632), fma(-2.0078433f, step(1.0039216f, _e637), _e637), fma(-2.0078433f, step(1.0039216f, _e642), _e642), _e629).xyz, _e646);
            let _e651 = fma(_e629, _e607.w, 0f);
            let _e654 = fma(2.0078433f, step(_e649.x, -0.50392157f), _e649.x);
            let _e660 = fma(2.0078433f, step(_e649.y, -0.50392157f), _e649.y);
            let _e666 = fma(2.0078433f, step(_e649.z, -0.50392157f), _e649.z);
            let _e671 = fma(2.0078433f, step(_e651, -0.50392157f), _e651);
            let _e674 = clamp(fma(-2.0078433f, step(1.5039216f, _e671), _e671), 0f, 1f);
            let _e675 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e654), _e654), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e660), _e660), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e666), _e666), 0f, 1f), _e674);
            let _e680 = vec4<f32>(_e675.x, _e675.y, _e675.z, _e674);
            let _e684 = global_3.member[_e65].member_4;
            phi_11533_ = _e680;
            if (_e684 > 0u) {
                let _e705 = (f32(((_e684 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e680, vec4<f32>((f32(((_e684 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e684 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e684 >> u32(8u)) & 255u)) * 0.003921569f), _e705), vec4(_e705));
            }
            let _e710 = phi_11533_;
            phi_11534_ = _e710;
            phi_11535_ = true;
            break;
        }
    }
    let _e712 = phi_11534_;
    let _e714 = phi_11535_;
    if !(_e714) {
        discard;
    }
    global_11 = _e712;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
