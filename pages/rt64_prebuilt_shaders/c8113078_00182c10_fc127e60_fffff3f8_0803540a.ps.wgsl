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

    let _e67 = global_5;
    let _e68 = global_6;
    let _e69 = global_7;
    let _e70 = global_8;
    switch i32(0u) {
        default: {
            let _e73 = dpdx(_e68);
            let _e74 = dpdy(_e68);
            let _e78 = global_3.member[_e70].member;
            if (_e67.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e83 = global_3.member[_e70].member_2;
            let _e87 = global_1.member[_e83].member_5;
            let _e91 = global_1.member[_e83].member_6;
            let _e95 = global_1.member[_e83].member_7;
            let _e99 = global_1.member[_e83].member_8;
            let _e103 = global_1.member[_e83].member_9;
            let _e107 = global_1.member[_e83].member_10;
            let _e111 = global_1.member[_e83].member_11;
            let _e115 = global_1.member[_e83].member_12;
            let _e116 = global_3.member[_e70].member_2;
            let _e120 = global_2.member[_e116].member;
            let _e124 = global_2.member[_e116].member_1;
            let _e128 = global_2.member[_e116].member_2;
            let _e132 = global_2.member[_e116].member_3;
            let _e136 = global_2.member[_e116].member_4;
            let _e140 = global_2.member[_e116].member_6;
            let _e145 = ((_e68 * 1f) * vec2<f32>(_e95, _e99));
            phi_3800_ = _e145;
            if !(((_e140 & 2u) != 0u)) {
                phi_3800_ = (round((_e145 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e151 = phi_3800_;
            phi_3806_ = _e151;
            if ((_e140 & 32u) != 0u) {
                phi_3806_ = (_e151 + vec2<f32>(0.5f, 0.5f));
            }
            let _e156 = phi_3806_;
            let _e162 = ((_e140 & 16u) != 0u);
            if _e162 {
                let _e163 = (_e73 * _e124);
                let _e164 = (_e74 * _e124);
                let _e169 = fma(0.5f, log2(max(dot(_e163, _e163), dot(_e164, _e164))), -0.25f);
                let _e171 = (_e136.z - 1f);
                let _e172 = floor(_e169);
                phi_3911_ = u32(min(_e172, _e171));
                phi_3912_ = u32(min((_e172 + 1f), _e171));
                phi_3913_ = _e169;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e179 = phi_3911_;
            let _e181 = phi_3912_;
            let _e183 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e186 = phi_3923_;
                let _e188 = phi_3925_;
                let _e190 = phi_3927_;
                local_6 = _e188;
                local_7 = _e186;
                local_10 = _e188;
                if (_e190 < select(1u, 2u, _e162)) {
                    let _e192 = (_e190 == 0u);
                    let _e193 = select(_e181, _e179, _e192);
                    let _e198 = vec2(f32((1u << u32((_e193 & 31u)))));
                    let _e199 = (fma(_e156, _e124, ((vec2<f32>(_e103, _e107) * _e120) * vec2<f32>(-0.25f, -0.25f))) / _e198);
                    let _e200 = (_e124 / _e198);
                    let _e202 = vec2<i32>(floor(_e199));
                    let _e214 = (fma(round((_e200.x * _e111)), 0.25f, (round((_e200.x * _e103)) * -0.25f)) + round((_e200.x - 1f)));
                    let _e216 = i32(clamp(f32(_e202.x), 0f, _e214));
                    let _e228 = (fma(round((_e200.y * _e115)), 0.25f, (round((_e200.y * _e107)) * -0.25f)) + round((_e200.y - 1f)));
                    let _e230 = i32(clamp(f32(_e202.y), 0f, _e228));
                    let _e234 = i32(round((f32(_e87) * _e200.x)));
                    switch i32(0u) {
                        default: {
                            let _e236 = (_e234 != 0i);
                            local = _e236;
                            local_2 = _e236;
                            local_4 = _e236;
                            if _e236 {
                                phi_4046_ = (_e216 - (_e234 * i32(floor((f32(_e216) / f32(_e234))))));
                                break;
                            } else {
                                phi_4046_ = _e216;
                                break;
                            }
                        }
                    }
                    let _e245 = phi_4046_;
                    let _e249 = i32(round((f32(_e91) * _e200.y)));
                    switch i32(0u) {
                        default: {
                            let _e251 = (_e249 != 0i);
                            local_1 = _e251;
                            local_3 = _e251;
                            local_5 = _e251;
                            if _e251 {
                                phi_4115_ = (_e230 - (_e249 * i32(floor((f32(_e230) / f32(_e249))))));
                                break;
                            } else {
                                phi_4115_ = _e230;
                                break;
                            }
                        }
                    }
                    let _e260 = phi_4115_;
                    let _e265 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e245, _e260)) & _e132) + _e128));
                    let _e266 = (_e202 + vec2<i32>(0i, 1i));
                    let _e270 = i32(clamp(f32(_e266.x), 0f, _e214));
                    let _e274 = i32(clamp(f32(_e266.y), 0f, _e228));
                    switch i32(0u) {
                        default: {
                            let _e277 = local;
                            if _e277 {
                                phi_4274_ = (_e270 - (_e234 * i32(floor((f32(_e270) / f32(_e234))))));
                                break;
                            } else {
                                phi_4274_ = _e270;
                                break;
                            }
                        }
                    }
                    let _e286 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e289 = local_1;
                            if _e289 {
                                phi_4343_ = (_e274 - (_e249 * i32(floor((f32(_e274) / f32(_e249))))));
                                break;
                            } else {
                                phi_4343_ = _e274;
                                break;
                            }
                        }
                    }
                    let _e298 = phi_4343_;
                    let _e303 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e286, _e298)) & _e132) + _e128));
                    let _e304 = (_e202 + vec2<i32>(1i, 0i));
                    let _e308 = i32(clamp(f32(_e304.x), 0f, _e214));
                    let _e312 = i32(clamp(f32(_e304.y), 0f, _e228));
                    switch i32(0u) {
                        default: {
                            let _e315 = local_2;
                            if _e315 {
                                phi_4502_ = (_e308 - (_e234 * i32(floor((f32(_e308) / f32(_e234))))));
                                break;
                            } else {
                                phi_4502_ = _e308;
                                break;
                            }
                        }
                    }
                    let _e324 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e327 = local_3;
                            if _e327 {
                                phi_4571_ = (_e312 - (_e249 * i32(floor((f32(_e312) / f32(_e249))))));
                                break;
                            } else {
                                phi_4571_ = _e312;
                                break;
                            }
                        }
                    }
                    let _e336 = phi_4571_;
                    let _e341 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e324, _e336)) & _e132) + _e128));
                    let _e342 = (_e202 + vec2<i32>(1i, 1i));
                    let _e346 = i32(clamp(f32(_e342.x), 0f, _e214));
                    let _e350 = i32(clamp(f32(_e342.y), 0f, _e228));
                    switch i32(0u) {
                        default: {
                            let _e353 = local_4;
                            if _e353 {
                                phi_4730_ = (_e346 - (_e234 * i32(floor((f32(_e346) / f32(_e234))))));
                                break;
                            } else {
                                phi_4730_ = _e346;
                                break;
                            }
                        }
                    }
                    let _e362 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e365 = local_5;
                            if _e365 {
                                phi_4799_ = (_e350 - (_e249 * i32(floor((f32(_e350) / f32(_e249))))));
                                break;
                            } else {
                                phi_4799_ = _e350;
                                break;
                            }
                        }
                    }
                    let _e374 = phi_4799_;
                    let _e379 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e362, _e374)) & _e132) + _e128));
                    let _e380 = bitcast<i32>(_e193);
                    let _e385 = textureLoad(global_4, vec3<i32>(_e265.x, _e265.y, _e380).xy, _e380);
                    let _e390 = textureLoad(global_4, vec3<i32>(_e303.x, _e303.y, _e380).xy, _e380);
                    let _e395 = textureLoad(global_4, vec3<i32>(_e341.x, _e341.y, _e380).xy, _e380);
                    let _e400 = textureLoad(global_4, vec3<i32>(_e379.x, _e379.y, _e380).xy, _e380);
                    let _e402 = (_e199 - vec2<f32>(_e202));
                    let _e420 = mix((mix(_e385, _e395, vec4(_e402.x)) + ((_e390 - _e385) * _e402.y)), (mix(_e400, _e390, vec4((1f - _e402.x))) + ((_e395 - _e400) * (1f - _e402.y))), vec4(step(1f, (_e402.x + _e402.y))));
                    let _e421 = vec4(_e192);
                    local_8 = select(_e420, _e186, _e421);
                    local_9 = select(_e188, _e420, _e421);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e580 = local_8;
                    phi_3923_ = _e580;
                    let _e583 = local_9;
                    phi_3925_ = _e583;
                    phi_3927_ = (_e190 + 1u);
                }
            }
            if !(_e162) {
                let _e603 = local_10;
                phi_6579_ = _e603;
            } else {
                let _e429 = local_6;
                let _e431 = local_7;
                phi_6579_ = mix(_e429, _e431, vec4(fract(_e183)));
            }
            let _e434 = phi_6579_;
            phi_6594_ = _e434;
            if ((_e140 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e434.x, _e434.y, _e434.z, select(0f, 1f, ((i32((round((_e434.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e451 = phi_6594_;
            let _e455 = global.member[_e78].member;
            let _e458 = fma(_e451.xyz, _e69.xyz, vec3<f32>(0f, 0f, 0f));
            let _e460 = fma(0f, 0f, _e451.w);
            let _e462 = fma(2.0078433f, step(_e460, -0.50392157f), _e460);
            let _e464 = fma(-2.0078433f, step(1.5039216f, _e462), _e462);
            let _e467 = fma(2.0078433f, step(_e458.x, -1.0039216f), _e458.x);
            let _e472 = fma(2.0078433f, step(_e458.y, -1.0039216f), _e458.y);
            let _e477 = fma(2.0078433f, step(_e458.z, -1.0039216f), _e458.z);
            let _e483 = fma(_e455.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e467), _e467), fma(-2.0078433f, step(1.0039216f, _e472), _e472), fma(-2.0078433f, step(1.0039216f, _e477), _e477), _e464).xyz, vec3<f32>(0f, 0f, 0f));
            let _e484 = fma(0f, 0f, _e464);
            let _e487 = fma(2.0078433f, step(_e483.x, -0.50392157f), _e483.x);
            let _e493 = fma(2.0078433f, step(_e483.y, -0.50392157f), _e483.y);
            let _e499 = fma(2.0078433f, step(_e483.z, -0.50392157f), _e483.z);
            let _e504 = fma(2.0078433f, step(_e484, -0.50392157f), _e484);
            let _e509 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e504), _e504), 0f, 1f));
            if (_e509 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e514 = global.member[_e78].member_4;
            let _e525 = ((((_e514.xyz * _e69.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e487), _e487), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e493), _e493), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e499), _e499), 0f, 1f), _e504).xyz * (1f - _e69.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e529 = vec4<f32>(_e525.x, _e525.y, _e525.z, 1f);
            let _e535 = vec4<f32>(_e529.x, _e529.y, _e529.z, min(_e509, 0.02745098f));
            let _e539 = global_3.member[_e70].member_4;
            phi_11528_ = _e535;
            if (_e539 > 0u) {
                let _e560 = (f32(((_e539 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e535, vec4<f32>((f32(((_e539 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e539 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e539 >> u32(8u)) & 255u)) * 0.003921569f), _e560), vec4(_e560));
            }
            let _e565 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e565;
            phi_11531_ = true;
            break;
        }
    }
    let _e567 = phi_11529_;
    let _e569 = phi_11530_;
    let _e571 = phi_11531_;
    if !(_e571) {
        discard;
    }
    global_9 = _e569;
    global_10 = _e567;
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
