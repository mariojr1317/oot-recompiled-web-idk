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
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3911_: u32;
    var phi_3912_: u32;
    var phi_3913_: f32;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4026_: i32;
    var phi_4028_: bool;
    var phi_4046_: i32;
    var phi_4063_: i32;
    var phi_4066_: vec2<i32>;
    var phi_4115_: i32;
    var phi_4254_: i32;
    var phi_4256_: bool;
    var phi_4274_: i32;
    var phi_4291_: i32;
    var phi_4294_: vec2<i32>;
    var local: bool;
    var phi_4343_: i32;
    var phi_4482_: i32;
    var phi_4484_: bool;
    var phi_4502_: i32;
    var phi_4519_: i32;
    var phi_4522_: vec2<i32>;
    var local_1: bool;
    var phi_4571_: i32;
    var phi_4710_: i32;
    var phi_4712_: bool;
    var phi_4730_: i32;
    var phi_4747_: i32;
    var phi_4750_: vec2<i32>;
    var local_2: bool;
    var phi_4799_: i32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;

    let _e66 = global_5;
    let _e67 = global_6;
    let _e68 = global_7;
    let _e69 = global_8;
    switch i32(0u) {
        default: {
            let _e72 = dpdx(_e67);
            let _e73 = dpdy(_e67);
            let _e77 = global_3.member[_e69].member;
            if (_e66.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e82 = global_3.member[_e69].member_2;
            let _e86 = global_1.member[_e82].member_5;
            let _e90 = global_1.member[_e82].member_6;
            let _e94 = global_1.member[_e82].member_7;
            let _e98 = global_1.member[_e82].member_8;
            let _e102 = global_1.member[_e82].member_9;
            let _e106 = global_1.member[_e82].member_10;
            let _e110 = global_1.member[_e82].member_11;
            let _e114 = global_1.member[_e82].member_12;
            let _e115 = global_3.member[_e69].member_2;
            let _e119 = global_2.member[_e115].member;
            let _e123 = global_2.member[_e115].member_1;
            let _e127 = global_2.member[_e115].member_2;
            let _e131 = global_2.member[_e115].member_3;
            let _e135 = global_2.member[_e115].member_4;
            let _e139 = global_2.member[_e115].member_6;
            let _e144 = ((_e67 * 1f) * vec2<f32>(_e94, _e98));
            phi_3800_ = _e144;
            if !(((_e139 & 2u) != 0u)) {
                phi_3800_ = (round((_e144 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e150 = phi_3800_;
            phi_3806_ = _e150;
            if ((_e139 & 32u) != 0u) {
                phi_3806_ = (_e150 + vec2<f32>(0.5f, 0.5f));
            }
            let _e155 = phi_3806_;
            let _e161 = ((_e139 & 16u) != 0u);
            if _e161 {
                let _e162 = (_e72 * _e123);
                let _e163 = (_e73 * _e123);
                let _e168 = fma(0.5f, log2(max(dot(_e162, _e162), dot(_e163, _e163))), -0.25f);
                let _e170 = (_e135.z - 1f);
                let _e171 = floor(_e168);
                phi_3911_ = u32(min(_e171, _e170));
                phi_3912_ = u32(min((_e171 + 1f), _e170));
                phi_3913_ = _e168;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e178 = phi_3911_;
            let _e180 = phi_3912_;
            let _e182 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e185 = phi_3923_;
                let _e187 = phi_3925_;
                let _e189 = phi_3927_;
                local_3 = _e187;
                local_4 = _e185;
                local_7 = _e187;
                if (_e189 < select(1u, 2u, _e161)) {
                    let _e191 = (_e189 == 0u);
                    let _e192 = select(_e180, _e178, _e191);
                    let _e197 = vec2(f32((1u << u32((_e192 & 31u)))));
                    let _e198 = (fma(_e155, _e123, ((vec2<f32>(_e102, _e106) * _e119) * vec2<f32>(-0.25f, -0.25f))) / _e197);
                    let _e199 = (_e123 / _e197);
                    let _e201 = vec2<i32>(floor(_e198));
                    let _e213 = (fma(round((_e199.x * _e110)), 0.25f, (round((_e199.x * _e102)) * -0.25f)) + round((_e199.x - 1f)));
                    let _e215 = i32(clamp(f32(_e201.x), 0f, _e213));
                    let _e227 = (fma(round((_e199.y * _e114)), 0.25f, (round((_e199.y * _e106)) * -0.25f)) + round((_e199.y - 1f)));
                    let _e230 = vec2<i32>(_e215, i32(clamp(f32(_e201.y), 0f, _e227)));
                    let _e234 = i32(round((f32(_e86) * _e199.x)));
                    let _e235 = (_e234 > 0i);
                    phi_4028_ = false;
                    if _e235 {
                        let _e236 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4026_ = (_e215 - (_e236 * i32(floor((f32(_e215) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4026_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e247 = phi_4026_;
                        phi_4028_ = (_e247 >= _e234);
                    }
                    let _e250 = phi_4028_;
                    if _e250 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4063_ = (_e215 - (_e234 * i32(floor((f32(_e215) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4063_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e276 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e234 - 1i) - _e276), _e230.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4046_ = (_e215 - (_e234 * i32(floor((f32(_e215) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4046_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e261 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e261, _e230.y);
                    }
                    let _e282 = phi_4066_;
                    let _e286 = i32(round((f32(_e90) * _e199.y)));
                    switch i32(0u) {
                        default: {
                            let _e289 = (_e286 != 0i);
                            local = _e289;
                            local_1 = _e289;
                            local_2 = _e289;
                            if _e289 {
                                phi_4115_ = (_e282.y - (_e286 * i32(floor((f32(_e282.y) / f32(_e286))))));
                                break;
                            } else {
                                phi_4115_ = _e282.y;
                                break;
                            }
                        }
                    }
                    let _e298 = phi_4115_;
                    let _e305 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e282.x, _e298)) & _e131) + _e127));
                    let _e306 = (_e201 + vec2<i32>(0i, 1i));
                    let _e310 = i32(clamp(f32(_e306.x), 0f, _e213));
                    let _e315 = vec2<i32>(_e310, i32(clamp(f32(_e306.y), 0f, _e227)));
                    phi_4256_ = false;
                    if _e235 {
                        let _e316 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e316 != 0i) {
                                    phi_4254_ = (_e310 - (_e316 * i32(floor((f32(_e310) / f32(_e316))))));
                                    break;
                                } else {
                                    phi_4254_ = _e310;
                                    break;
                                }
                            }
                        }
                        let _e327 = phi_4254_;
                        phi_4256_ = (_e327 >= _e234);
                    }
                    let _e330 = phi_4256_;
                    if _e330 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4291_ = (_e310 - (_e234 * i32(floor((f32(_e310) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4291_ = _e310;
                                    break;
                                }
                            }
                        }
                        let _e356 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e234 - 1i) - _e356), _e315.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4274_ = (_e310 - (_e234 * i32(floor((f32(_e310) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4274_ = _e310;
                                    break;
                                }
                            }
                        }
                        let _e341 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e341, _e315.y);
                    }
                    let _e362 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e366 = local;
                            if _e366 {
                                phi_4343_ = (_e362.y - (_e286 * i32(floor((f32(_e362.y) / f32(_e286))))));
                                break;
                            } else {
                                phi_4343_ = _e362.y;
                                break;
                            }
                        }
                    }
                    let _e375 = phi_4343_;
                    let _e382 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e362.x, _e375)) & _e131) + _e127));
                    let _e383 = (_e201 + vec2<i32>(1i, 0i));
                    let _e387 = i32(clamp(f32(_e383.x), 0f, _e213));
                    let _e392 = vec2<i32>(_e387, i32(clamp(f32(_e383.y), 0f, _e227)));
                    phi_4484_ = false;
                    if _e235 {
                        let _e393 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e393 != 0i) {
                                    phi_4482_ = (_e387 - (_e393 * i32(floor((f32(_e387) / f32(_e393))))));
                                    break;
                                } else {
                                    phi_4482_ = _e387;
                                    break;
                                }
                            }
                        }
                        let _e404 = phi_4482_;
                        phi_4484_ = (_e404 >= _e234);
                    }
                    let _e407 = phi_4484_;
                    if _e407 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4519_ = (_e387 - (_e234 * i32(floor((f32(_e387) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4519_ = _e387;
                                    break;
                                }
                            }
                        }
                        let _e433 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e234 - 1i) - _e433), _e392.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4502_ = (_e387 - (_e234 * i32(floor((f32(_e387) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4502_ = _e387;
                                    break;
                                }
                            }
                        }
                        let _e418 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e418, _e392.y);
                    }
                    let _e439 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e443 = local_1;
                            if _e443 {
                                phi_4571_ = (_e439.y - (_e286 * i32(floor((f32(_e439.y) / f32(_e286))))));
                                break;
                            } else {
                                phi_4571_ = _e439.y;
                                break;
                            }
                        }
                    }
                    let _e452 = phi_4571_;
                    let _e459 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e439.x, _e452)) & _e131) + _e127));
                    let _e460 = (_e201 + vec2<i32>(1i, 1i));
                    let _e464 = i32(clamp(f32(_e460.x), 0f, _e213));
                    let _e469 = vec2<i32>(_e464, i32(clamp(f32(_e460.y), 0f, _e227)));
                    phi_4712_ = false;
                    if _e235 {
                        let _e470 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e470 != 0i) {
                                    phi_4710_ = (_e464 - (_e470 * i32(floor((f32(_e464) / f32(_e470))))));
                                    break;
                                } else {
                                    phi_4710_ = _e464;
                                    break;
                                }
                            }
                        }
                        let _e481 = phi_4710_;
                        phi_4712_ = (_e481 >= _e234);
                    }
                    let _e484 = phi_4712_;
                    if _e484 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4747_ = (_e464 - (_e234 * i32(floor((f32(_e464) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4747_ = _e464;
                                    break;
                                }
                            }
                        }
                        let _e510 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e234 - 1i) - _e510), _e469.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4730_ = (_e464 - (_e234 * i32(floor((f32(_e464) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4730_ = _e464;
                                    break;
                                }
                            }
                        }
                        let _e495 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e495, _e469.y);
                    }
                    let _e516 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e520 = local_2;
                            if _e520 {
                                phi_4799_ = (_e516.y - (_e286 * i32(floor((f32(_e516.y) / f32(_e286))))));
                                break;
                            } else {
                                phi_4799_ = _e516.y;
                                break;
                            }
                        }
                    }
                    let _e529 = phi_4799_;
                    let _e536 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e516.x, _e529)) & _e131) + _e127));
                    let _e537 = bitcast<i32>(_e192);
                    let _e542 = textureLoad(global_4, vec3<i32>(_e305.x, _e305.y, _e537).xy, _e537);
                    let _e547 = textureLoad(global_4, vec3<i32>(_e382.x, _e382.y, _e537).xy, _e537);
                    let _e552 = textureLoad(global_4, vec3<i32>(_e459.x, _e459.y, _e537).xy, _e537);
                    let _e557 = textureLoad(global_4, vec3<i32>(_e536.x, _e536.y, _e537).xy, _e537);
                    let _e559 = (_e198 - vec2<f32>(_e201));
                    let _e577 = mix((mix(_e542, _e552, vec4(_e559.x)) + ((_e547 - _e542) * _e559.y)), (mix(_e557, _e547, vec4((1f - _e559.x))) + ((_e552 - _e557) * (1f - _e559.y))), vec4(step(1f, (_e559.x + _e559.y))));
                    let _e578 = vec4(_e191);
                    local_5 = select(_e577, _e185, _e578);
                    local_6 = select(_e187, _e577, _e578);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e727 = local_5;
                    phi_3923_ = _e727;
                    let _e730 = local_6;
                    phi_3925_ = _e730;
                    phi_3927_ = (_e189 + 1u);
                }
            }
            if !(_e161) {
                let _e763 = local_7;
                phi_6579_ = _e763;
            } else {
                let _e586 = local_3;
                let _e588 = local_4;
                phi_6579_ = mix(_e586, _e588, vec4(fract(_e182)));
            }
            let _e591 = phi_6579_;
            phi_6594_ = _e591;
            if ((_e139 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e591.x, _e591.y, _e591.z, select(0f, 1f, ((i32((round((_e591.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e608 = phi_6594_;
            let _e612 = global.member[_e77].member;
            let _e615 = fma(_e608.xyz, _e68.xyz, vec3<f32>(0f, 0f, 0f));
            let _e617 = fma(0f, 0f, _e608.w);
            let _e619 = fma(2.0078433f, step(_e617, -0.50392157f), _e617);
            let _e624 = fma(2.0078433f, step(_e615.x, -1.0039216f), _e615.x);
            let _e629 = fma(2.0078433f, step(_e615.y, -1.0039216f), _e615.y);
            let _e634 = fma(2.0078433f, step(_e615.z, -1.0039216f), _e615.z);
            let _e640 = fma(_e612.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e624), _e624), fma(-2.0078433f, step(1.0039216f, _e629), _e629), fma(-2.0078433f, step(1.0039216f, _e634), _e634), fma(-2.0078433f, step(1.5039216f, _e619), _e619)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e643 = fma(2.0078433f, step(_e640.x, -0.50392157f), _e640.x);
            let _e649 = fma(2.0078433f, step(_e640.y, -0.50392157f), _e640.y);
            let _e655 = fma(2.0078433f, step(_e640.z, -0.50392157f), _e640.z);
            let _e663 = global.member[_e77].member_4;
            let _e674 = ((((_e663.xyz * _e68.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e643), _e643), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e649), _e649), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e655), _e655), 0f, 1f), f32()).xyz * (1f - _e68.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e678 = vec4<f32>(_e674.x, _e674.y, _e674.z, 1f);
            let _e684 = vec4<f32>(_e678.x, _e678.y, _e678.z, min(0.03137255f, 0.02745098f));
            let _e688 = global_3.member[_e69].member_4;
            phi_11533_ = _e684;
            if (_e688 > 0u) {
                let _e709 = (f32(((_e688 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e684, vec4<f32>((f32(((_e688 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e688 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e688 >> u32(8u)) & 255u)) * 0.003921569f), _e709), vec4(_e709));
            }
            let _e714 = phi_11533_;
            phi_11534_ = _e714;
            phi_11535_ = true;
            break;
        }
    }
    let _e716 = phi_11534_;
    let _e718 = phi_11535_;
    if !(_e718) {
        discard;
    }
    global_9 = _e716;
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
