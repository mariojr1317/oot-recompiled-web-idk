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
    var phi_4046_: i32;
    var phi_4115_: i32;
    var local: bool;
    var phi_4274_: i32;
    var local_1: bool;
    var phi_4343_: i32;
    var local_2: bool;
    var phi_4502_: i32;
    var local_3: bool;
    var phi_4571_: i32;
    var local_4: bool;
    var phi_4730_: i32;
    var local_5: bool;
    var phi_4799_: i32;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_8: vec4<f32>;
    var local_9: vec4<f32>;
    var local_10: vec4<f32>;

    let _e65 = global_5;
    let _e66 = global_6;
    let _e67 = global_7;
    let _e68 = global_8;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e66);
            let _e72 = dpdy(_e66);
            let _e76 = global_3.member[_e68].member;
            if (_e65.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e81 = global_3.member[_e68].member_2;
            let _e85 = global_1.member[_e81].member_5;
            let _e89 = global_1.member[_e81].member_6;
            let _e93 = global_1.member[_e81].member_7;
            let _e97 = global_1.member[_e81].member_8;
            let _e101 = global_1.member[_e81].member_9;
            let _e105 = global_1.member[_e81].member_10;
            let _e109 = global_1.member[_e81].member_11;
            let _e113 = global_1.member[_e81].member_12;
            let _e114 = global_3.member[_e68].member_2;
            let _e118 = global_2.member[_e114].member;
            let _e122 = global_2.member[_e114].member_1;
            let _e126 = global_2.member[_e114].member_2;
            let _e130 = global_2.member[_e114].member_3;
            let _e134 = global_2.member[_e114].member_4;
            let _e138 = global_2.member[_e114].member_6;
            let _e143 = ((_e66 * 1f) * vec2<f32>(_e93, _e97));
            phi_3800_ = _e143;
            if !(((_e138 & 2u) != 0u)) {
                phi_3800_ = (round((_e143 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e149 = phi_3800_;
            phi_3806_ = _e149;
            if ((_e138 & 32u) != 0u) {
                phi_3806_ = (_e149 + vec2<f32>(0.5f, 0.5f));
            }
            let _e154 = phi_3806_;
            let _e160 = ((_e138 & 16u) != 0u);
            if _e160 {
                let _e161 = (_e71 * _e122);
                let _e162 = (_e72 * _e122);
                let _e167 = fma(0.5f, log2(max(dot(_e161, _e161), dot(_e162, _e162))), -0.25f);
                let _e169 = (_e134.z - 1f);
                let _e170 = floor(_e167);
                phi_3911_ = u32(min(_e170, _e169));
                phi_3912_ = u32(min((_e170 + 1f), _e169));
                phi_3913_ = _e167;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e177 = phi_3911_;
            let _e179 = phi_3912_;
            let _e181 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e184 = phi_3923_;
                let _e186 = phi_3925_;
                let _e188 = phi_3927_;
                local_6 = _e186;
                local_7 = _e184;
                local_10 = _e186;
                if (_e188 < select(1u, 2u, _e160)) {
                    let _e190 = (_e188 == 0u);
                    let _e191 = select(_e179, _e177, _e190);
                    let _e196 = vec2(f32((1u << u32((_e191 & 31u)))));
                    let _e197 = (fma(_e154, _e122, ((vec2<f32>(_e101, _e105) * _e118) * vec2<f32>(-0.25f, -0.25f))) / _e196);
                    let _e198 = (_e122 / _e196);
                    let _e200 = vec2<i32>(floor(_e197));
                    let _e212 = (fma(round((_e198.x * _e109)), 0.25f, (round((_e198.x * _e101)) * -0.25f)) + round((_e198.x - 1f)));
                    let _e214 = i32(clamp(f32(_e200.x), 0f, _e212));
                    let _e226 = (fma(round((_e198.y * _e113)), 0.25f, (round((_e198.y * _e105)) * -0.25f)) + round((_e198.y - 1f)));
                    let _e228 = i32(clamp(f32(_e200.y), 0f, _e226));
                    let _e232 = i32(round((f32(_e85) * _e198.x)));
                    switch i32(0u) {
                        default: {
                            let _e234 = (_e232 != 0i);
                            local = _e234;
                            local_2 = _e234;
                            local_4 = _e234;
                            if _e234 {
                                phi_4046_ = (_e214 - (_e232 * i32(floor((f32(_e214) / f32(_e232))))));
                                break;
                            } else {
                                phi_4046_ = _e214;
                                break;
                            }
                        }
                    }
                    let _e243 = phi_4046_;
                    let _e247 = i32(round((f32(_e89) * _e198.y)));
                    switch i32(0u) {
                        default: {
                            let _e249 = (_e247 != 0i);
                            local_1 = _e249;
                            local_3 = _e249;
                            local_5 = _e249;
                            if _e249 {
                                phi_4115_ = (_e228 - (_e247 * i32(floor((f32(_e228) / f32(_e247))))));
                                break;
                            } else {
                                phi_4115_ = _e228;
                                break;
                            }
                        }
                    }
                    let _e258 = phi_4115_;
                    let _e263 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e243, _e258)) & _e130) + _e126));
                    let _e264 = (_e200 + vec2<i32>(0i, 1i));
                    let _e268 = i32(clamp(f32(_e264.x), 0f, _e212));
                    let _e272 = i32(clamp(f32(_e264.y), 0f, _e226));
                    switch i32(0u) {
                        default: {
                            let _e275 = local;
                            if _e275 {
                                phi_4274_ = (_e268 - (_e232 * i32(floor((f32(_e268) / f32(_e232))))));
                                break;
                            } else {
                                phi_4274_ = _e268;
                                break;
                            }
                        }
                    }
                    let _e284 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e287 = local_1;
                            if _e287 {
                                phi_4343_ = (_e272 - (_e247 * i32(floor((f32(_e272) / f32(_e247))))));
                                break;
                            } else {
                                phi_4343_ = _e272;
                                break;
                            }
                        }
                    }
                    let _e296 = phi_4343_;
                    let _e301 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e284, _e296)) & _e130) + _e126));
                    let _e302 = (_e200 + vec2<i32>(1i, 0i));
                    let _e306 = i32(clamp(f32(_e302.x), 0f, _e212));
                    let _e310 = i32(clamp(f32(_e302.y), 0f, _e226));
                    switch i32(0u) {
                        default: {
                            let _e313 = local_2;
                            if _e313 {
                                phi_4502_ = (_e306 - (_e232 * i32(floor((f32(_e306) / f32(_e232))))));
                                break;
                            } else {
                                phi_4502_ = _e306;
                                break;
                            }
                        }
                    }
                    let _e322 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e325 = local_3;
                            if _e325 {
                                phi_4571_ = (_e310 - (_e247 * i32(floor((f32(_e310) / f32(_e247))))));
                                break;
                            } else {
                                phi_4571_ = _e310;
                                break;
                            }
                        }
                    }
                    let _e334 = phi_4571_;
                    let _e339 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e322, _e334)) & _e130) + _e126));
                    let _e340 = (_e200 + vec2<i32>(1i, 1i));
                    let _e344 = i32(clamp(f32(_e340.x), 0f, _e212));
                    let _e348 = i32(clamp(f32(_e340.y), 0f, _e226));
                    switch i32(0u) {
                        default: {
                            let _e351 = local_4;
                            if _e351 {
                                phi_4730_ = (_e344 - (_e232 * i32(floor((f32(_e344) / f32(_e232))))));
                                break;
                            } else {
                                phi_4730_ = _e344;
                                break;
                            }
                        }
                    }
                    let _e360 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e363 = local_5;
                            if _e363 {
                                phi_4799_ = (_e348 - (_e247 * i32(floor((f32(_e348) / f32(_e247))))));
                                break;
                            } else {
                                phi_4799_ = _e348;
                                break;
                            }
                        }
                    }
                    let _e372 = phi_4799_;
                    let _e377 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e360, _e372)) & _e130) + _e126));
                    let _e378 = bitcast<i32>(_e191);
                    let _e383 = textureLoad(global_4, vec3<i32>(_e263.x, _e263.y, _e378).xy, _e378);
                    let _e388 = textureLoad(global_4, vec3<i32>(_e301.x, _e301.y, _e378).xy, _e378);
                    let _e393 = textureLoad(global_4, vec3<i32>(_e339.x, _e339.y, _e378).xy, _e378);
                    let _e398 = textureLoad(global_4, vec3<i32>(_e377.x, _e377.y, _e378).xy, _e378);
                    let _e400 = (_e197 - vec2<f32>(_e200));
                    let _e418 = mix((mix(_e383, _e393, vec4(_e400.x)) + ((_e388 - _e383) * _e400.y)), (mix(_e398, _e388, vec4((1f - _e400.x))) + ((_e393 - _e398) * (1f - _e400.y))), vec4(step(1f, (_e400.x + _e400.y))));
                    let _e419 = vec4(_e190);
                    local_8 = select(_e418, _e184, _e419);
                    local_9 = select(_e186, _e418, _e419);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e576 = local_8;
                    phi_3923_ = _e576;
                    let _e579 = local_9;
                    phi_3925_ = _e579;
                    phi_3927_ = (_e188 + 1u);
                }
            }
            if !(_e160) {
                let _e599 = local_10;
                phi_6579_ = _e599;
            } else {
                let _e427 = local_6;
                let _e429 = local_7;
                phi_6579_ = mix(_e427, _e429, vec4(fract(_e181)));
            }
            let _e432 = phi_6579_;
            phi_6594_ = _e432;
            if ((_e138 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e432.x, _e432.y, _e432.z, select(0f, 1f, ((i32((round((_e432.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e449 = phi_6594_;
            let _e453 = global.member[_e76].member;
            let _e456 = fma(_e449.xyz, _e67.xyz, vec3<f32>(0f, 0f, 0f));
            let _e458 = fma(0f, 0f, _e449.w);
            let _e460 = fma(2.0078433f, step(_e458, -0.50392157f), _e458);
            let _e462 = fma(-2.0078433f, step(1.5039216f, _e460), _e460);
            let _e465 = fma(2.0078433f, step(_e456.x, -1.0039216f), _e456.x);
            let _e470 = fma(2.0078433f, step(_e456.y, -1.0039216f), _e456.y);
            let _e475 = fma(2.0078433f, step(_e456.z, -1.0039216f), _e456.z);
            let _e481 = fma(_e453.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e465), _e465), fma(-2.0078433f, step(1.0039216f, _e470), _e470), fma(-2.0078433f, step(1.0039216f, _e475), _e475), _e462).xyz, vec3<f32>(0f, 0f, 0f));
            let _e482 = fma(0f, 0f, _e462);
            let _e485 = fma(2.0078433f, step(_e481.x, -0.50392157f), _e481.x);
            let _e491 = fma(2.0078433f, step(_e481.y, -0.50392157f), _e481.y);
            let _e497 = fma(2.0078433f, step(_e481.z, -0.50392157f), _e481.z);
            let _e502 = fma(2.0078433f, step(_e482, -0.50392157f), _e482);
            let _e507 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e502), _e502), 0f, 1f));
            if (_e507 < 0.003921569f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e512 = global.member[_e76].member_4;
            let _e523 = ((((_e512.xyz * _e67.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e485), _e485), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f), _e502).xyz * (1f - _e67.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e527 = vec4<f32>(_e523.x, _e523.y, _e523.z, 1f);
            let _e533 = vec4<f32>(_e527.x, _e527.y, _e527.z, min(_e507, 0.02745098f));
            let _e537 = global_3.member[_e68].member_4;
            phi_11533_ = _e533;
            if (_e537 > 0u) {
                let _e558 = (f32(((_e537 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e533, vec4<f32>((f32(((_e537 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e537 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e537 >> u32(8u)) & 255u)) * 0.003921569f), _e558), vec4(_e558));
            }
            let _e563 = phi_11533_;
            phi_11534_ = _e563;
            phi_11535_ = true;
            break;
        }
    }
    let _e565 = phi_11534_;
    let _e567 = phi_11535_;
    if !(_e567) {
        discard;
    }
    global_9 = _e565;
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
