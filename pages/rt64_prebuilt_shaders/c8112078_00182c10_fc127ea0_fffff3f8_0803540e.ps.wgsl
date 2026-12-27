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

    let _e69 = global_5;
    let _e70 = global_6;
    let _e71 = global_7;
    let _e72 = global_8;
    switch i32(0u) {
        default: {
            let _e75 = dpdx(_e70);
            let _e76 = dpdy(_e70);
            let _e80 = global_3.member[_e72].member;
            if (_e69.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e85 = global_3.member[_e72].member_2;
            let _e89 = global_1.member[_e85].member_5;
            let _e93 = global_1.member[_e85].member_6;
            let _e97 = global_1.member[_e85].member_7;
            let _e101 = global_1.member[_e85].member_8;
            let _e105 = global_1.member[_e85].member_9;
            let _e109 = global_1.member[_e85].member_10;
            let _e113 = global_1.member[_e85].member_11;
            let _e117 = global_1.member[_e85].member_12;
            let _e118 = global_3.member[_e72].member_2;
            let _e122 = global_2.member[_e118].member;
            let _e126 = global_2.member[_e118].member_1;
            let _e130 = global_2.member[_e118].member_2;
            let _e134 = global_2.member[_e118].member_3;
            let _e138 = global_2.member[_e118].member_4;
            let _e142 = global_2.member[_e118].member_6;
            let _e147 = ((_e70 * 1f) * vec2<f32>(_e97, _e101));
            phi_3800_ = _e147;
            if !(((_e142 & 2u) != 0u)) {
                phi_3800_ = (round((_e147 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e153 = phi_3800_;
            phi_3806_ = _e153;
            if ((_e142 & 32u) != 0u) {
                phi_3806_ = (_e153 + vec2<f32>(0.5f, 0.5f));
            }
            let _e158 = phi_3806_;
            let _e164 = ((_e142 & 16u) != 0u);
            if _e164 {
                let _e165 = (_e75 * _e126);
                let _e166 = (_e76 * _e126);
                let _e171 = fma(0.5f, log2(max(dot(_e165, _e165), dot(_e166, _e166))), -0.25f);
                let _e173 = (_e138.z - 1f);
                let _e174 = floor(_e171);
                phi_3911_ = u32(min(_e174, _e173));
                phi_3912_ = u32(min((_e174 + 1f), _e173));
                phi_3913_ = _e171;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e181 = phi_3911_;
            let _e183 = phi_3912_;
            let _e185 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e188 = phi_3923_;
                let _e190 = phi_3925_;
                let _e192 = phi_3927_;
                local_6 = _e190;
                local_7 = _e188;
                local_10 = _e190;
                if (_e192 < select(1u, 2u, _e164)) {
                    let _e194 = (_e192 == 0u);
                    let _e195 = select(_e183, _e181, _e194);
                    let _e200 = vec2(f32((1u << u32((_e195 & 31u)))));
                    let _e201 = (fma(_e158, _e126, ((vec2<f32>(_e105, _e109) * _e122) * vec2<f32>(-0.25f, -0.25f))) / _e200);
                    let _e202 = (_e126 / _e200);
                    let _e204 = vec2<i32>(floor(_e201));
                    let _e216 = (fma(round((_e202.x * _e113)), 0.25f, (round((_e202.x * _e105)) * -0.25f)) + round((_e202.x - 1f)));
                    let _e218 = i32(clamp(f32(_e204.x), 0f, _e216));
                    let _e230 = (fma(round((_e202.y * _e117)), 0.25f, (round((_e202.y * _e109)) * -0.25f)) + round((_e202.y - 1f)));
                    let _e232 = i32(clamp(f32(_e204.y), 0f, _e230));
                    let _e236 = i32(round((f32(_e89) * _e202.x)));
                    switch i32(0u) {
                        default: {
                            let _e238 = (_e236 != 0i);
                            local = _e238;
                            local_2 = _e238;
                            local_4 = _e238;
                            if _e238 {
                                phi_4046_ = (_e218 - (_e236 * i32(floor((f32(_e218) / f32(_e236))))));
                                break;
                            } else {
                                phi_4046_ = _e218;
                                break;
                            }
                        }
                    }
                    let _e247 = phi_4046_;
                    let _e251 = i32(round((f32(_e93) * _e202.y)));
                    switch i32(0u) {
                        default: {
                            let _e253 = (_e251 != 0i);
                            local_1 = _e253;
                            local_3 = _e253;
                            local_5 = _e253;
                            if _e253 {
                                phi_4115_ = (_e232 - (_e251 * i32(floor((f32(_e232) / f32(_e251))))));
                                break;
                            } else {
                                phi_4115_ = _e232;
                                break;
                            }
                        }
                    }
                    let _e262 = phi_4115_;
                    let _e267 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e247, _e262)) & _e134) + _e130));
                    let _e268 = (_e204 + vec2<i32>(0i, 1i));
                    let _e272 = i32(clamp(f32(_e268.x), 0f, _e216));
                    let _e276 = i32(clamp(f32(_e268.y), 0f, _e230));
                    switch i32(0u) {
                        default: {
                            let _e279 = local;
                            if _e279 {
                                phi_4274_ = (_e272 - (_e236 * i32(floor((f32(_e272) / f32(_e236))))));
                                break;
                            } else {
                                phi_4274_ = _e272;
                                break;
                            }
                        }
                    }
                    let _e288 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e291 = local_1;
                            if _e291 {
                                phi_4343_ = (_e276 - (_e251 * i32(floor((f32(_e276) / f32(_e251))))));
                                break;
                            } else {
                                phi_4343_ = _e276;
                                break;
                            }
                        }
                    }
                    let _e300 = phi_4343_;
                    let _e305 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e288, _e300)) & _e134) + _e130));
                    let _e306 = (_e204 + vec2<i32>(1i, 0i));
                    let _e310 = i32(clamp(f32(_e306.x), 0f, _e216));
                    let _e314 = i32(clamp(f32(_e306.y), 0f, _e230));
                    switch i32(0u) {
                        default: {
                            let _e317 = local_2;
                            if _e317 {
                                phi_4502_ = (_e310 - (_e236 * i32(floor((f32(_e310) / f32(_e236))))));
                                break;
                            } else {
                                phi_4502_ = _e310;
                                break;
                            }
                        }
                    }
                    let _e326 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e329 = local_3;
                            if _e329 {
                                phi_4571_ = (_e314 - (_e251 * i32(floor((f32(_e314) / f32(_e251))))));
                                break;
                            } else {
                                phi_4571_ = _e314;
                                break;
                            }
                        }
                    }
                    let _e338 = phi_4571_;
                    let _e343 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e326, _e338)) & _e134) + _e130));
                    let _e344 = (_e204 + vec2<i32>(1i, 1i));
                    let _e348 = i32(clamp(f32(_e344.x), 0f, _e216));
                    let _e352 = i32(clamp(f32(_e344.y), 0f, _e230));
                    switch i32(0u) {
                        default: {
                            let _e355 = local_4;
                            if _e355 {
                                phi_4730_ = (_e348 - (_e236 * i32(floor((f32(_e348) / f32(_e236))))));
                                break;
                            } else {
                                phi_4730_ = _e348;
                                break;
                            }
                        }
                    }
                    let _e364 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e367 = local_5;
                            if _e367 {
                                phi_4799_ = (_e352 - (_e251 * i32(floor((f32(_e352) / f32(_e251))))));
                                break;
                            } else {
                                phi_4799_ = _e352;
                                break;
                            }
                        }
                    }
                    let _e376 = phi_4799_;
                    let _e381 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e364, _e376)) & _e134) + _e130));
                    let _e382 = bitcast<i32>(_e195);
                    let _e387 = textureLoad(global_4, vec3<i32>(_e267.x, _e267.y, _e382).xy, _e382);
                    let _e392 = textureLoad(global_4, vec3<i32>(_e305.x, _e305.y, _e382).xy, _e382);
                    let _e397 = textureLoad(global_4, vec3<i32>(_e343.x, _e343.y, _e382).xy, _e382);
                    let _e402 = textureLoad(global_4, vec3<i32>(_e381.x, _e381.y, _e382).xy, _e382);
                    let _e404 = (_e201 - vec2<f32>(_e204));
                    let _e422 = mix((mix(_e387, _e397, vec4(_e404.x)) + ((_e392 - _e387) * _e404.y)), (mix(_e402, _e392, vec4((1f - _e404.x))) + ((_e397 - _e402) * (1f - _e404.y))), vec4(step(1f, (_e404.x + _e404.y))));
                    let _e423 = vec4(_e194);
                    local_8 = select(_e422, _e188, _e423);
                    local_9 = select(_e190, _e422, _e423);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e574 = local_8;
                    phi_3923_ = _e574;
                    let _e577 = local_9;
                    phi_3925_ = _e577;
                    phi_3927_ = (_e192 + 1u);
                }
            }
            if !(_e164) {
                let _e597 = local_10;
                phi_6579_ = _e597;
            } else {
                let _e431 = local_6;
                let _e433 = local_7;
                phi_6579_ = mix(_e431, _e433, vec4(fract(_e185)));
            }
            let _e436 = phi_6579_;
            phi_6594_ = _e436;
            if ((_e142 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e436.x, _e436.y, _e436.z, select(0f, 1f, ((i32((round((_e436.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e453 = phi_6594_;
            let _e457 = global.member[_e80].member_3;
            let _e460 = fma(_e453.xyz, _e71.xyz, vec3<f32>(0f, 0f, 0f));
            let _e462 = fma(0f, 0f, _e453.w);
            let _e464 = fma(2.0078433f, step(_e462, -0.50392157f), _e462);
            let _e469 = fma(2.0078433f, step(_e460.x, -1.0039216f), _e460.x);
            let _e474 = fma(2.0078433f, step(_e460.y, -1.0039216f), _e460.y);
            let _e479 = fma(2.0078433f, step(_e460.z, -1.0039216f), _e460.z);
            let _e485 = fma(_e457.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e469), _e469), fma(-2.0078433f, step(1.0039216f, _e474), _e474), fma(-2.0078433f, step(1.0039216f, _e479), _e479), fma(-2.0078433f, step(1.5039216f, _e464), _e464)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e488 = fma(2.0078433f, step(_e485.x, -0.50392157f), _e485.x);
            let _e494 = fma(2.0078433f, step(_e485.y, -0.50392157f), _e485.y);
            let _e500 = fma(2.0078433f, step(_e485.z, -0.50392157f), _e485.z);
            let _e508 = global.member[_e80].member_4;
            let _e519 = ((((_e508.xyz * _e71.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e488), _e488), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e494), _e494), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e500), _e500), 0f, 1f), f32()).xyz * (1f - _e71.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e523 = vec4<f32>(_e519.x, _e519.y, _e519.z, 1f);
            let _e529 = vec4<f32>(_e523.x, _e523.y, _e523.z, min(0.03137255f, 0.02745098f));
            let _e533 = global_3.member[_e72].member_4;
            phi_11528_ = _e529;
            if (_e533 > 0u) {
                let _e554 = (f32(((_e533 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e529, vec4<f32>((f32(((_e533 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e533 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e533 >> u32(8u)) & 255u)) * 0.003921569f), _e554), vec4(_e554));
            }
            let _e559 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e559;
            phi_11531_ = true;
            break;
        }
    }
    let _e561 = phi_11529_;
    let _e563 = phi_11530_;
    let _e565 = phi_11531_;
    if !(_e565) {
        discard;
    }
    global_9 = _e563;
    global_10 = _e561;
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
