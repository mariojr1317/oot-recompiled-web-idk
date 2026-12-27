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

    let _e63 = global_5;
    let _e64 = global_6;
    let _e65 = global_7;
    let _e66 = global_8;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e64);
            let _e70 = dpdy(_e64);
            let _e74 = global_3.member[_e66].member;
            if (_e63.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = global_3.member[_e66].member_2;
            let _e83 = global_1.member[_e79].member_5;
            let _e87 = global_1.member[_e79].member_6;
            let _e91 = global_1.member[_e79].member_7;
            let _e95 = global_1.member[_e79].member_8;
            let _e99 = global_1.member[_e79].member_9;
            let _e103 = global_1.member[_e79].member_10;
            let _e107 = global_1.member[_e79].member_11;
            let _e108 = global_3.member[_e66].member_2;
            let _e112 = global_2.member[_e108].member;
            let _e116 = global_2.member[_e108].member_1;
            let _e120 = global_2.member[_e108].member_2;
            let _e124 = global_2.member[_e108].member_3;
            let _e128 = global_2.member[_e108].member_4;
            let _e132 = global_2.member[_e108].member_6;
            let _e137 = ((_e64 * 1f) * vec2<f32>(_e91, _e95));
            phi_3800_ = _e137;
            if !(((_e132 & 2u) != 0u)) {
                phi_3800_ = (round((_e137 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e143 = phi_3800_;
            phi_3806_ = _e143;
            if ((_e132 & 32u) != 0u) {
                phi_3806_ = (_e143 + vec2<f32>(0.5f, 0.5f));
            }
            let _e148 = phi_3806_;
            let _e154 = ((_e132 & 16u) != 0u);
            if _e154 {
                let _e155 = (_e69 * _e116);
                let _e156 = (_e70 * _e116);
                let _e161 = fma(0.5f, log2(max(dot(_e155, _e155), dot(_e156, _e156))), -0.25f);
                let _e163 = (_e128.z - 1f);
                let _e164 = floor(_e161);
                phi_3911_ = u32(min(_e164, _e163));
                phi_3912_ = u32(min((_e164 + 1f), _e163));
                phi_3913_ = _e161;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e171 = phi_3911_;
            let _e173 = phi_3912_;
            let _e175 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e178 = phi_3923_;
                let _e180 = phi_3925_;
                let _e182 = phi_3927_;
                local_6 = _e180;
                local_7 = _e178;
                local_10 = _e180;
                if (_e182 < select(1u, 2u, _e154)) {
                    let _e184 = (_e182 == 0u);
                    let _e185 = select(_e173, _e171, _e184);
                    let _e190 = vec2(f32((1u << u32((_e185 & 31u)))));
                    let _e191 = (fma(_e148, _e116, ((vec2<f32>(_e99, _e103) * _e112) * vec2<f32>(-0.25f, -0.25f))) / _e190);
                    let _e192 = (_e116 / _e190);
                    let _e194 = vec2<i32>(floor(_e191));
                    let _e206 = (fma(round((_e192.x * _e107)), 0.25f, (round((_e192.x * _e99)) * -0.25f)) + round((_e192.x - 1f)));
                    let _e208 = i32(clamp(f32(_e194.x), 0f, _e206));
                    let _e212 = i32(round((f32(_e83) * _e192.x)));
                    switch i32(0u) {
                        default: {
                            let _e214 = (_e212 != 0i);
                            local = _e214;
                            local_2 = _e214;
                            local_4 = _e214;
                            if _e214 {
                                phi_4046_ = (_e208 - (_e212 * i32(floor((f32(_e208) / f32(_e212))))));
                                break;
                            } else {
                                phi_4046_ = _e208;
                                break;
                            }
                        }
                    }
                    let _e223 = phi_4046_;
                    let _e228 = i32(round((f32(_e87) * _e192.y)));
                    switch i32(0u) {
                        default: {
                            let _e231 = (_e228 != 0i);
                            local_1 = _e231;
                            local_3 = _e231;
                            local_5 = _e231;
                            if _e231 {
                                phi_4115_ = (_e194.y - (_e228 * i32(floor((f32(_e194.y) / f32(_e228))))));
                                break;
                            } else {
                                phi_4115_ = _e194.y;
                                break;
                            }
                        }
                    }
                    let _e240 = phi_4115_;
                    let _e245 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e223, _e240)) & _e124) + _e120));
                    let _e246 = (_e194 + vec2<i32>(0i, 1i));
                    let _e250 = i32(clamp(f32(_e246.x), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e253 = local;
                            if _e253 {
                                phi_4274_ = (_e250 - (_e212 * i32(floor((f32(_e250) / f32(_e212))))));
                                break;
                            } else {
                                phi_4274_ = _e250;
                                break;
                            }
                        }
                    }
                    let _e262 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e266 = local_1;
                            if _e266 {
                                phi_4343_ = (_e246.y - (_e228 * i32(floor((f32(_e246.y) / f32(_e228))))));
                                break;
                            } else {
                                phi_4343_ = _e246.y;
                                break;
                            }
                        }
                    }
                    let _e275 = phi_4343_;
                    let _e280 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e262, _e275)) & _e124) + _e120));
                    let _e281 = (_e194 + vec2<i32>(1i, 0i));
                    let _e285 = i32(clamp(f32(_e281.x), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e288 = local_2;
                            if _e288 {
                                phi_4502_ = (_e285 - (_e212 * i32(floor((f32(_e285) / f32(_e212))))));
                                break;
                            } else {
                                phi_4502_ = _e285;
                                break;
                            }
                        }
                    }
                    let _e297 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e301 = local_3;
                            if _e301 {
                                phi_4571_ = (_e281.y - (_e228 * i32(floor((f32(_e281.y) / f32(_e228))))));
                                break;
                            } else {
                                phi_4571_ = _e281.y;
                                break;
                            }
                        }
                    }
                    let _e310 = phi_4571_;
                    let _e315 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e297, _e310)) & _e124) + _e120));
                    let _e316 = (_e194 + vec2<i32>(1i, 1i));
                    let _e320 = i32(clamp(f32(_e316.x), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e323 = local_4;
                            if _e323 {
                                phi_4730_ = (_e320 - (_e212 * i32(floor((f32(_e320) / f32(_e212))))));
                                break;
                            } else {
                                phi_4730_ = _e320;
                                break;
                            }
                        }
                    }
                    let _e332 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e336 = local_5;
                            if _e336 {
                                phi_4799_ = (_e316.y - (_e228 * i32(floor((f32(_e316.y) / f32(_e228))))));
                                break;
                            } else {
                                phi_4799_ = _e316.y;
                                break;
                            }
                        }
                    }
                    let _e345 = phi_4799_;
                    let _e350 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e332, _e345)) & _e124) + _e120));
                    let _e351 = bitcast<i32>(_e185);
                    let _e356 = textureLoad(global_4, vec3<i32>(_e245.x, _e245.y, _e351).xy, _e351);
                    let _e361 = textureLoad(global_4, vec3<i32>(_e280.x, _e280.y, _e351).xy, _e351);
                    let _e366 = textureLoad(global_4, vec3<i32>(_e315.x, _e315.y, _e351).xy, _e351);
                    let _e371 = textureLoad(global_4, vec3<i32>(_e350.x, _e350.y, _e351).xy, _e351);
                    let _e373 = (_e191 - vec2<f32>(_e194));
                    let _e391 = mix((mix(_e356, _e366, vec4(_e373.x)) + ((_e361 - _e356) * _e373.y)), (mix(_e371, _e361, vec4((1f - _e373.x))) + ((_e366 - _e371) * (1f - _e373.y))), vec4(step(1f, (_e373.x + _e373.y))));
                    let _e392 = vec4(_e184);
                    local_8 = select(_e391, _e178, _e392);
                    local_9 = select(_e180, _e391, _e392);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e559 = local_8;
                    phi_3923_ = _e559;
                    let _e562 = local_9;
                    phi_3925_ = _e562;
                    phi_3927_ = (_e182 + 1u);
                }
            }
            if !(_e154) {
                let _e582 = local_10;
                phi_6579_ = _e582;
            } else {
                let _e400 = local_6;
                let _e402 = local_7;
                phi_6579_ = mix(_e400, _e402, vec4(fract(_e175)));
            }
            let _e405 = phi_6579_;
            phi_6594_ = _e405;
            if ((_e132 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e405.x, _e405.y, _e405.z, select(0f, 1f, ((i32((round((_e405.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e422 = phi_6594_;
            let _e426 = global.member[_e74].member;
            let _e431 = global.member[_e74].member_1[0i];
            let _e434 = fma(_e422.xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e437 = fma(_e422.w, _e426.w, 0f);
            let _e439 = fma(2.0078433f, step(_e437, -0.50392157f), _e437);
            let _e441 = fma(-2.0078433f, step(1.5039216f, _e439), _e439);
            let _e444 = fma(2.0078433f, step(_e434.x, -0.50392157f), _e434.x);
            let _e449 = fma(2.0078433f, step(_e434.y, -0.50392157f), _e434.y);
            let _e454 = fma(2.0078433f, step(_e434.z, -0.50392157f), _e434.z);
            let _e460 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e444), _e444), fma(-2.0078433f, step(1.5039216f, _e449), _e449), fma(-2.0078433f, step(1.5039216f, _e454), _e454), _e441).xyz, _e426.xyz, vec3<f32>(0f, 0f, 0f));
            let _e461 = fma(_e422.w, _e431, _e441);
            let _e464 = fma(2.0078433f, step(_e460.x, -0.50392157f), _e460.x);
            let _e470 = fma(2.0078433f, step(_e460.y, -0.50392157f), _e460.y);
            let _e476 = fma(2.0078433f, step(_e460.z, -0.50392157f), _e460.z);
            let _e481 = fma(2.0078433f, step(_e461, -0.50392157f), _e461);
            let _e485 = clamp(fma(-2.0078433f, step(1.5039216f, _e481), _e481), 0f, 1f);
            let _e489 = global.member[_e74].member_4;
            let _e500 = ((((_e489.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e464), _e464), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e470), _e470), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e476), _e476), 0f, 1f), _e481).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e504 = vec4<f32>(_e500.x, _e500.y, _e500.z, _e485);
            let _e514 = vec4<f32>(_e504.x, _e504.y, _e504.z, 0.03137255f);
            let _e518 = global_3.member[_e66].member_4;
            phi_11528_ = _e514;
            if (_e518 > 0u) {
                let _e539 = (f32(((_e518 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e514, vec4<f32>((f32(((_e518 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e518 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e518 >> u32(8u)) & 255u)) * 0.003921569f), _e539), vec4(_e539));
            }
            let _e544 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e485);
            phi_11530_ = _e544;
            phi_11531_ = true;
            break;
        }
    }
    let _e546 = phi_11529_;
    let _e548 = phi_11530_;
    let _e550 = phi_11531_;
    if !(_e550) {
        discard;
    }
    global_9 = _e548;
    global_10 = _e546;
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
