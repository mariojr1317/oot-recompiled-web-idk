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
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;
var<private> global_10: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_8: vec4<f32>;
    var local_9: vec4<f32>;
    var local_10: vec4<f32>;

    let _e61 = global_5;
    let _e62 = global_6;
    let _e63 = global_8;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_5;
            let _e84 = global_1.member[_e76].member_6;
            let _e88 = global_1.member[_e76].member_7;
            let _e92 = global_1.member[_e76].member_8;
            let _e96 = global_1.member[_e76].member_9;
            let _e100 = global_1.member[_e76].member_10;
            let _e104 = global_1.member[_e76].member_11;
            let _e108 = global_1.member[_e76].member_12;
            let _e109 = global_3.member[_e63].member_2;
            let _e113 = global_2.member[_e109].member;
            let _e117 = global_2.member[_e109].member_1;
            let _e121 = global_2.member[_e109].member_2;
            let _e125 = global_2.member[_e109].member_3;
            let _e129 = global_2.member[_e109].member_4;
            let _e133 = global_2.member[_e109].member_6;
            let _e138 = ((_e62 * 1f) * vec2<f32>(_e88, _e92));
            phi_3800_ = _e138;
            if !(((_e133 & 2u) != 0u)) {
                phi_3800_ = (round((_e138 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e144 = phi_3800_;
            phi_3806_ = _e144;
            if ((_e133 & 32u) != 0u) {
                phi_3806_ = (_e144 + vec2<f32>(0.5f, 0.5f));
            }
            let _e149 = phi_3806_;
            let _e155 = ((_e133 & 16u) != 0u);
            if _e155 {
                let _e156 = (_e66 * _e117);
                let _e157 = (_e67 * _e117);
                let _e162 = fma(0.5f, log2(max(dot(_e156, _e156), dot(_e157, _e157))), -0.25f);
                let _e164 = (_e129.z - 1f);
                let _e165 = floor(_e162);
                phi_3911_ = u32(min(_e165, _e164));
                phi_3912_ = u32(min((_e165 + 1f), _e164));
                phi_3913_ = _e162;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e172 = phi_3911_;
            let _e174 = phi_3912_;
            let _e176 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e179 = phi_3923_;
                let _e181 = phi_3925_;
                let _e183 = phi_3927_;
                local_6 = _e181;
                local_7 = _e179;
                local_10 = _e181;
                if (_e183 < select(1u, 2u, _e155)) {
                    let _e185 = (_e183 == 0u);
                    let _e186 = select(_e174, _e172, _e185);
                    let _e191 = vec2(f32((1u << u32((_e186 & 31u)))));
                    let _e192 = (fma(_e149, _e117, ((vec2<f32>(_e96, _e100) * _e113) * vec2<f32>(-0.25f, -0.25f))) / _e191);
                    let _e193 = (_e117 / _e191);
                    let _e195 = vec2<i32>(floor(_e192));
                    let _e207 = (fma(round((_e193.x * _e104)), 0.25f, (round((_e193.x * _e96)) * -0.25f)) + round((_e193.x - 1f)));
                    let _e209 = i32(clamp(f32(_e195.x), 0f, _e207));
                    let _e221 = (fma(round((_e193.y * _e108)), 0.25f, (round((_e193.y * _e100)) * -0.25f)) + round((_e193.y - 1f)));
                    let _e223 = i32(clamp(f32(_e195.y), 0f, _e221));
                    let _e227 = i32(round((f32(_e80) * _e193.x)));
                    switch i32(0u) {
                        default: {
                            let _e229 = (_e227 != 0i);
                            local = _e229;
                            local_2 = _e229;
                            local_4 = _e229;
                            if _e229 {
                                phi_4046_ = (_e209 - (_e227 * i32(floor((f32(_e209) / f32(_e227))))));
                                break;
                            } else {
                                phi_4046_ = _e209;
                                break;
                            }
                        }
                    }
                    let _e238 = phi_4046_;
                    let _e242 = i32(round((f32(_e84) * _e193.y)));
                    switch i32(0u) {
                        default: {
                            let _e244 = (_e242 != 0i);
                            local_1 = _e244;
                            local_3 = _e244;
                            local_5 = _e244;
                            if _e244 {
                                phi_4115_ = (_e223 - (_e242 * i32(floor((f32(_e223) / f32(_e242))))));
                                break;
                            } else {
                                phi_4115_ = _e223;
                                break;
                            }
                        }
                    }
                    let _e253 = phi_4115_;
                    let _e258 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e238, _e253)) & _e125) + _e121));
                    let _e259 = (_e195 + vec2<i32>(0i, 1i));
                    let _e263 = i32(clamp(f32(_e259.x), 0f, _e207));
                    let _e267 = i32(clamp(f32(_e259.y), 0f, _e221));
                    switch i32(0u) {
                        default: {
                            let _e270 = local;
                            if _e270 {
                                phi_4274_ = (_e263 - (_e227 * i32(floor((f32(_e263) / f32(_e227))))));
                                break;
                            } else {
                                phi_4274_ = _e263;
                                break;
                            }
                        }
                    }
                    let _e279 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e282 = local_1;
                            if _e282 {
                                phi_4343_ = (_e267 - (_e242 * i32(floor((f32(_e267) / f32(_e242))))));
                                break;
                            } else {
                                phi_4343_ = _e267;
                                break;
                            }
                        }
                    }
                    let _e291 = phi_4343_;
                    let _e296 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e279, _e291)) & _e125) + _e121));
                    let _e297 = (_e195 + vec2<i32>(1i, 0i));
                    let _e301 = i32(clamp(f32(_e297.x), 0f, _e207));
                    let _e305 = i32(clamp(f32(_e297.y), 0f, _e221));
                    switch i32(0u) {
                        default: {
                            let _e308 = local_2;
                            if _e308 {
                                phi_4502_ = (_e301 - (_e227 * i32(floor((f32(_e301) / f32(_e227))))));
                                break;
                            } else {
                                phi_4502_ = _e301;
                                break;
                            }
                        }
                    }
                    let _e317 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e320 = local_3;
                            if _e320 {
                                phi_4571_ = (_e305 - (_e242 * i32(floor((f32(_e305) / f32(_e242))))));
                                break;
                            } else {
                                phi_4571_ = _e305;
                                break;
                            }
                        }
                    }
                    let _e329 = phi_4571_;
                    let _e334 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e317, _e329)) & _e125) + _e121));
                    let _e335 = (_e195 + vec2<i32>(1i, 1i));
                    let _e339 = i32(clamp(f32(_e335.x), 0f, _e207));
                    let _e343 = i32(clamp(f32(_e335.y), 0f, _e221));
                    switch i32(0u) {
                        default: {
                            let _e346 = local_4;
                            if _e346 {
                                phi_4730_ = (_e339 - (_e227 * i32(floor((f32(_e339) / f32(_e227))))));
                                break;
                            } else {
                                phi_4730_ = _e339;
                                break;
                            }
                        }
                    }
                    let _e355 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e358 = local_5;
                            if _e358 {
                                phi_4799_ = (_e343 - (_e242 * i32(floor((f32(_e343) / f32(_e242))))));
                                break;
                            } else {
                                phi_4799_ = _e343;
                                break;
                            }
                        }
                    }
                    let _e367 = phi_4799_;
                    let _e372 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e355, _e367)) & _e125) + _e121));
                    let _e373 = bitcast<i32>(_e186);
                    let _e378 = textureLoad(global_4, vec3<i32>(_e258.x, _e258.y, _e373).xy, _e373);
                    let _e383 = textureLoad(global_4, vec3<i32>(_e296.x, _e296.y, _e373).xy, _e373);
                    let _e388 = textureLoad(global_4, vec3<i32>(_e334.x, _e334.y, _e373).xy, _e373);
                    let _e393 = textureLoad(global_4, vec3<i32>(_e372.x, _e372.y, _e373).xy, _e373);
                    let _e395 = (_e192 - vec2<f32>(_e195));
                    let _e413 = mix((mix(_e378, _e388, vec4(_e395.x)) + ((_e383 - _e378) * _e395.y)), (mix(_e393, _e383, vec4((1f - _e395.x))) + ((_e388 - _e393) * (1f - _e395.y))), vec4(step(1f, (_e395.x + _e395.y))));
                    let _e414 = vec4(_e185);
                    local_8 = select(_e413, _e179, _e414);
                    local_9 = select(_e181, _e413, _e414);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e539 = local_8;
                    phi_3923_ = _e539;
                    let _e542 = local_9;
                    phi_3925_ = _e542;
                    phi_3927_ = (_e183 + 1u);
                }
            }
            if !(_e155) {
                let _e562 = local_10;
                phi_6579_ = _e562;
            } else {
                let _e422 = local_6;
                let _e424 = local_7;
                phi_6579_ = mix(_e422, _e424, vec4(fract(_e176)));
            }
            let _e427 = phi_6579_;
            phi_6594_ = _e427;
            if ((_e133 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e427.x, _e427.y, _e427.z, select(0f, 1f, ((i32((round((_e427.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e444 = phi_6594_;
            let _e448 = global.member[_e71].member;
            let _e452 = global.member[_e71].member_3;
            let _e454 = _e452.xyz;
            let _e457 = fma((_e448.xyz - _e454), _e444.xyz, _e454);
            let _e460 = fma(_e448.w, _e444.w, 0f);
            let _e463 = fma(2.0078433f, step(_e457.x, -0.50392157f), _e457.x);
            let _e469 = fma(2.0078433f, step(_e457.y, -0.50392157f), _e457.y);
            let _e475 = fma(2.0078433f, step(_e457.z, -0.50392157f), _e457.z);
            let _e480 = fma(2.0078433f, step(_e460, -0.50392157f), _e460);
            let _e483 = clamp(fma(-2.0078433f, step(1.5039216f, _e480), _e480), 0f, 1f);
            let _e484 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e463), _e463), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e469), _e469), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e475), _e475), 0f, 1f), _e483);
            let _e494 = vec4<f32>(_e484.x, _e484.y, _e484.z, 0f);
            let _e498 = global_3.member[_e63].member_4;
            phi_11528_ = _e494;
            if (_e498 > 0u) {
                let _e519 = (f32(((_e498 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e494, vec4<f32>((f32(((_e498 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e498 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e498 >> u32(8u)) & 255u)) * 0.003921569f), _e519), vec4(_e519));
            }
            let _e524 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e483);
            phi_11530_ = _e524;
            phi_11531_ = true;
            break;
        }
    }
    let _e526 = phi_11529_;
    let _e528 = phi_11530_;
    let _e530 = phi_11531_;
    if !(_e530) {
        discard;
    }
    global_9 = _e528;
    global_10 = _e526;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e10 = global_9;
    let _e11 = global_10;
    return FragmentOutput(_e10, _e11);
}
