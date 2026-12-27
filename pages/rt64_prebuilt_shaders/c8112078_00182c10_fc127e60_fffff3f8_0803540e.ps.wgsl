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

    let _e68 = global_5;
    let _e69 = global_6;
    let _e70 = global_7;
    let _e71 = global_8;
    switch i32(0u) {
        default: {
            let _e74 = dpdx(_e69);
            let _e75 = dpdy(_e69);
            let _e79 = global_3.member[_e71].member;
            if (_e68.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e84 = global_3.member[_e71].member_2;
            let _e88 = global_1.member[_e84].member_5;
            let _e92 = global_1.member[_e84].member_6;
            let _e96 = global_1.member[_e84].member_7;
            let _e100 = global_1.member[_e84].member_8;
            let _e104 = global_1.member[_e84].member_9;
            let _e108 = global_1.member[_e84].member_10;
            let _e112 = global_1.member[_e84].member_11;
            let _e116 = global_1.member[_e84].member_12;
            let _e117 = global_3.member[_e71].member_2;
            let _e121 = global_2.member[_e117].member;
            let _e125 = global_2.member[_e117].member_1;
            let _e129 = global_2.member[_e117].member_2;
            let _e133 = global_2.member[_e117].member_3;
            let _e137 = global_2.member[_e117].member_4;
            let _e141 = global_2.member[_e117].member_6;
            let _e146 = ((_e69 * 1f) * vec2<f32>(_e96, _e100));
            phi_3800_ = _e146;
            if !(((_e141 & 2u) != 0u)) {
                phi_3800_ = (round((_e146 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e152 = phi_3800_;
            phi_3806_ = _e152;
            if ((_e141 & 32u) != 0u) {
                phi_3806_ = (_e152 + vec2<f32>(0.5f, 0.5f));
            }
            let _e157 = phi_3806_;
            let _e163 = ((_e141 & 16u) != 0u);
            if _e163 {
                let _e164 = (_e74 * _e125);
                let _e165 = (_e75 * _e125);
                let _e170 = fma(0.5f, log2(max(dot(_e164, _e164), dot(_e165, _e165))), -0.25f);
                let _e172 = (_e137.z - 1f);
                let _e173 = floor(_e170);
                phi_3911_ = u32(min(_e173, _e172));
                phi_3912_ = u32(min((_e173 + 1f), _e172));
                phi_3913_ = _e170;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e180 = phi_3911_;
            let _e182 = phi_3912_;
            let _e184 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e187 = phi_3923_;
                let _e189 = phi_3925_;
                let _e191 = phi_3927_;
                local_6 = _e189;
                local_7 = _e187;
                local_10 = _e189;
                if (_e191 < select(1u, 2u, _e163)) {
                    let _e193 = (_e191 == 0u);
                    let _e194 = select(_e182, _e180, _e193);
                    let _e199 = vec2(f32((1u << u32((_e194 & 31u)))));
                    let _e200 = (fma(_e157, _e125, ((vec2<f32>(_e104, _e108) * _e121) * vec2<f32>(-0.25f, -0.25f))) / _e199);
                    let _e201 = (_e125 / _e199);
                    let _e203 = vec2<i32>(floor(_e200));
                    let _e215 = (fma(round((_e201.x * _e112)), 0.25f, (round((_e201.x * _e104)) * -0.25f)) + round((_e201.x - 1f)));
                    let _e217 = i32(clamp(f32(_e203.x), 0f, _e215));
                    let _e229 = (fma(round((_e201.y * _e116)), 0.25f, (round((_e201.y * _e108)) * -0.25f)) + round((_e201.y - 1f)));
                    let _e231 = i32(clamp(f32(_e203.y), 0f, _e229));
                    let _e235 = i32(round((f32(_e88) * _e201.x)));
                    switch i32(0u) {
                        default: {
                            let _e237 = (_e235 != 0i);
                            local = _e237;
                            local_2 = _e237;
                            local_4 = _e237;
                            if _e237 {
                                phi_4046_ = (_e217 - (_e235 * i32(floor((f32(_e217) / f32(_e235))))));
                                break;
                            } else {
                                phi_4046_ = _e217;
                                break;
                            }
                        }
                    }
                    let _e246 = phi_4046_;
                    let _e250 = i32(round((f32(_e92) * _e201.y)));
                    switch i32(0u) {
                        default: {
                            let _e252 = (_e250 != 0i);
                            local_1 = _e252;
                            local_3 = _e252;
                            local_5 = _e252;
                            if _e252 {
                                phi_4115_ = (_e231 - (_e250 * i32(floor((f32(_e231) / f32(_e250))))));
                                break;
                            } else {
                                phi_4115_ = _e231;
                                break;
                            }
                        }
                    }
                    let _e261 = phi_4115_;
                    let _e266 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e246, _e261)) & _e133) + _e129));
                    let _e267 = (_e203 + vec2<i32>(0i, 1i));
                    let _e271 = i32(clamp(f32(_e267.x), 0f, _e215));
                    let _e275 = i32(clamp(f32(_e267.y), 0f, _e229));
                    switch i32(0u) {
                        default: {
                            let _e278 = local;
                            if _e278 {
                                phi_4274_ = (_e271 - (_e235 * i32(floor((f32(_e271) / f32(_e235))))));
                                break;
                            } else {
                                phi_4274_ = _e271;
                                break;
                            }
                        }
                    }
                    let _e287 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e290 = local_1;
                            if _e290 {
                                phi_4343_ = (_e275 - (_e250 * i32(floor((f32(_e275) / f32(_e250))))));
                                break;
                            } else {
                                phi_4343_ = _e275;
                                break;
                            }
                        }
                    }
                    let _e299 = phi_4343_;
                    let _e304 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e287, _e299)) & _e133) + _e129));
                    let _e305 = (_e203 + vec2<i32>(1i, 0i));
                    let _e309 = i32(clamp(f32(_e305.x), 0f, _e215));
                    let _e313 = i32(clamp(f32(_e305.y), 0f, _e229));
                    switch i32(0u) {
                        default: {
                            let _e316 = local_2;
                            if _e316 {
                                phi_4502_ = (_e309 - (_e235 * i32(floor((f32(_e309) / f32(_e235))))));
                                break;
                            } else {
                                phi_4502_ = _e309;
                                break;
                            }
                        }
                    }
                    let _e325 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e328 = local_3;
                            if _e328 {
                                phi_4571_ = (_e313 - (_e250 * i32(floor((f32(_e313) / f32(_e250))))));
                                break;
                            } else {
                                phi_4571_ = _e313;
                                break;
                            }
                        }
                    }
                    let _e337 = phi_4571_;
                    let _e342 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e325, _e337)) & _e133) + _e129));
                    let _e343 = (_e203 + vec2<i32>(1i, 1i));
                    let _e347 = i32(clamp(f32(_e343.x), 0f, _e215));
                    let _e351 = i32(clamp(f32(_e343.y), 0f, _e229));
                    switch i32(0u) {
                        default: {
                            let _e354 = local_4;
                            if _e354 {
                                phi_4730_ = (_e347 - (_e235 * i32(floor((f32(_e347) / f32(_e235))))));
                                break;
                            } else {
                                phi_4730_ = _e347;
                                break;
                            }
                        }
                    }
                    let _e363 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e366 = local_5;
                            if _e366 {
                                phi_4799_ = (_e351 - (_e250 * i32(floor((f32(_e351) / f32(_e250))))));
                                break;
                            } else {
                                phi_4799_ = _e351;
                                break;
                            }
                        }
                    }
                    let _e375 = phi_4799_;
                    let _e380 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e363, _e375)) & _e133) + _e129));
                    let _e381 = bitcast<i32>(_e194);
                    let _e386 = textureLoad(global_4, vec3<i32>(_e266.x, _e266.y, _e381).xy, _e381);
                    let _e391 = textureLoad(global_4, vec3<i32>(_e304.x, _e304.y, _e381).xy, _e381);
                    let _e396 = textureLoad(global_4, vec3<i32>(_e342.x, _e342.y, _e381).xy, _e381);
                    let _e401 = textureLoad(global_4, vec3<i32>(_e380.x, _e380.y, _e381).xy, _e381);
                    let _e403 = (_e200 - vec2<f32>(_e203));
                    let _e421 = mix((mix(_e386, _e396, vec4(_e403.x)) + ((_e391 - _e386) * _e403.y)), (mix(_e401, _e391, vec4((1f - _e403.x))) + ((_e396 - _e401) * (1f - _e403.y))), vec4(step(1f, (_e403.x + _e403.y))));
                    let _e422 = vec4(_e193);
                    local_8 = select(_e421, _e187, _e422);
                    local_9 = select(_e189, _e421, _e422);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e573 = local_8;
                    phi_3923_ = _e573;
                    let _e576 = local_9;
                    phi_3925_ = _e576;
                    phi_3927_ = (_e191 + 1u);
                }
            }
            if !(_e163) {
                let _e596 = local_10;
                phi_6579_ = _e596;
            } else {
                let _e430 = local_6;
                let _e432 = local_7;
                phi_6579_ = mix(_e430, _e432, vec4(fract(_e184)));
            }
            let _e435 = phi_6579_;
            phi_6594_ = _e435;
            if ((_e141 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e435.x, _e435.y, _e435.z, select(0f, 1f, ((i32((round((_e435.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e452 = phi_6594_;
            let _e456 = global.member[_e79].member;
            let _e459 = fma(_e452.xyz, _e70.xyz, vec3<f32>(0f, 0f, 0f));
            let _e461 = fma(0f, 0f, _e452.w);
            let _e463 = fma(2.0078433f, step(_e461, -0.50392157f), _e461);
            let _e468 = fma(2.0078433f, step(_e459.x, -1.0039216f), _e459.x);
            let _e473 = fma(2.0078433f, step(_e459.y, -1.0039216f), _e459.y);
            let _e478 = fma(2.0078433f, step(_e459.z, -1.0039216f), _e459.z);
            let _e484 = fma(_e456.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e468), _e468), fma(-2.0078433f, step(1.0039216f, _e473), _e473), fma(-2.0078433f, step(1.0039216f, _e478), _e478), fma(-2.0078433f, step(1.5039216f, _e463), _e463)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e487 = fma(2.0078433f, step(_e484.x, -0.50392157f), _e484.x);
            let _e493 = fma(2.0078433f, step(_e484.y, -0.50392157f), _e484.y);
            let _e499 = fma(2.0078433f, step(_e484.z, -0.50392157f), _e484.z);
            let _e507 = global.member[_e79].member_4;
            let _e518 = ((((_e507.xyz * _e70.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e487), _e487), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e493), _e493), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e499), _e499), 0f, 1f), f32()).xyz * (1f - _e70.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e522 = vec4<f32>(_e518.x, _e518.y, _e518.z, 1f);
            let _e528 = vec4<f32>(_e522.x, _e522.y, _e522.z, min(0.03137255f, 0.02745098f));
            let _e532 = global_3.member[_e71].member_4;
            phi_11528_ = _e528;
            if (_e532 > 0u) {
                let _e553 = (f32(((_e532 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e528, vec4<f32>((f32(((_e532 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e532 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e532 >> u32(8u)) & 255u)) * 0.003921569f), _e553), vec4(_e553));
            }
            let _e558 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e558;
            phi_11531_ = true;
            break;
        }
    }
    let _e560 = phi_11529_;
    let _e562 = phi_11530_;
    let _e564 = phi_11531_;
    if !(_e564) {
        discard;
    }
    global_9 = _e562;
    global_10 = _e560;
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
