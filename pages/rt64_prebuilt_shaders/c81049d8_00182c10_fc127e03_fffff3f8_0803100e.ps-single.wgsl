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

    let _e60 = global_5;
    let _e61 = global_6;
    let _e62 = global_7;
    let _e63 = global_8;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e61);
            let _e67 = dpdy(_e61);
            let _e71 = global_3.member[_e63].member;
            if (_e60.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_5;
            let _e84 = global_1.member[_e76].member_6;
            let _e88 = global_1.member[_e76].member_7;
            let _e92 = global_1.member[_e76].member_8;
            let _e96 = global_1.member[_e76].member_9;
            let _e100 = global_1.member[_e76].member_10;
            let _e104 = global_1.member[_e76].member_12;
            let _e105 = global_3.member[_e63].member_2;
            let _e109 = global_2.member[_e105].member;
            let _e113 = global_2.member[_e105].member_1;
            let _e117 = global_2.member[_e105].member_2;
            let _e121 = global_2.member[_e105].member_3;
            let _e125 = global_2.member[_e105].member_4;
            let _e129 = global_2.member[_e105].member_6;
            let _e134 = ((_e61 * 1f) * vec2<f32>(_e88, _e92));
            phi_3800_ = _e134;
            if !(((_e129 & 2u) != 0u)) {
                phi_3800_ = (round((_e134 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e140 = phi_3800_;
            phi_3806_ = _e140;
            if ((_e129 & 32u) != 0u) {
                phi_3806_ = (_e140 + vec2<f32>(0.5f, 0.5f));
            }
            let _e145 = phi_3806_;
            let _e151 = ((_e129 & 16u) != 0u);
            if _e151 {
                let _e152 = (_e66 * _e113);
                let _e153 = (_e67 * _e113);
                let _e158 = fma(0.5f, log2(max(dot(_e152, _e152), dot(_e153, _e153))), -0.25f);
                let _e160 = (_e125.z - 1f);
                let _e161 = floor(_e158);
                phi_3911_ = u32(min(_e161, _e160));
                phi_3912_ = u32(min((_e161 + 1f), _e160));
                phi_3913_ = _e158;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e168 = phi_3911_;
            let _e170 = phi_3912_;
            let _e172 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e175 = phi_3923_;
                let _e177 = phi_3925_;
                let _e179 = phi_3927_;
                local_6 = _e177;
                local_7 = _e175;
                local_10 = _e177;
                if (_e179 < select(1u, 2u, _e151)) {
                    let _e181 = (_e179 == 0u);
                    let _e182 = select(_e170, _e168, _e181);
                    let _e187 = vec2(f32((1u << u32((_e182 & 31u)))));
                    let _e188 = (fma(_e145, _e113, ((vec2<f32>(_e96, _e100) * _e109) * vec2<f32>(-0.25f, -0.25f))) / _e187);
                    let _e189 = (_e113 / _e187);
                    let _e191 = vec2<i32>(floor(_e188));
                    let _e203 = (fma(round((_e189.y * _e104)), 0.25f, (round((_e189.y * _e100)) * -0.25f)) + round((_e189.y - 1f)));
                    let _e205 = i32(clamp(f32(_e191.y), 0f, _e203));
                    let _e210 = i32(round((f32(_e80) * _e189.x)));
                    switch i32(0u) {
                        default: {
                            let _e213 = (_e210 != 0i);
                            local = _e213;
                            local_2 = _e213;
                            local_4 = _e213;
                            if _e213 {
                                phi_4046_ = (_e191.x - (_e210 * i32(floor((f32(_e191.x) / f32(_e210))))));
                                break;
                            } else {
                                phi_4046_ = _e191.x;
                                break;
                            }
                        }
                    }
                    let _e222 = phi_4046_;
                    let _e223 = vec2<i32>(_e222, _e205);
                    let _e227 = i32(round((f32(_e84) * _e189.y)));
                    switch i32(0u) {
                        default: {
                            let _e229 = (_e227 != 0i);
                            local_1 = _e229;
                            local_3 = _e229;
                            local_5 = _e229;
                            if _e229 {
                                phi_4115_ = (_e205 - (_e227 * i32(floor((f32(_e205) / f32(_e227))))));
                                break;
                            } else {
                                phi_4115_ = _e205;
                                break;
                            }
                        }
                    }
                    let _e238 = phi_4115_;
                    let _e245 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e223.x, _e238)) & _e121) + _e117));
                    let _e246 = (_e191 + vec2<i32>(0i, 1i));
                    let _e250 = i32(clamp(f32(_e246.y), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e254 = local;
                            if _e254 {
                                phi_4274_ = (_e246.x - (_e210 * i32(floor((f32(_e246.x) / f32(_e210))))));
                                break;
                            } else {
                                phi_4274_ = _e246.x;
                                break;
                            }
                        }
                    }
                    let _e263 = phi_4274_;
                    let _e264 = vec2<i32>(_e263, _e250);
                    switch i32(0u) {
                        default: {
                            let _e267 = local_1;
                            if _e267 {
                                phi_4343_ = (_e250 - (_e227 * i32(floor((f32(_e250) / f32(_e227))))));
                                break;
                            } else {
                                phi_4343_ = _e250;
                                break;
                            }
                        }
                    }
                    let _e276 = phi_4343_;
                    let _e283 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e264.x, _e276)) & _e121) + _e117));
                    let _e284 = (_e191 + vec2<i32>(1i, 0i));
                    let _e288 = i32(clamp(f32(_e284.y), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e292 = local_2;
                            if _e292 {
                                phi_4502_ = (_e284.x - (_e210 * i32(floor((f32(_e284.x) / f32(_e210))))));
                                break;
                            } else {
                                phi_4502_ = _e284.x;
                                break;
                            }
                        }
                    }
                    let _e301 = phi_4502_;
                    let _e302 = vec2<i32>(_e301, _e288);
                    switch i32(0u) {
                        default: {
                            let _e305 = local_3;
                            if _e305 {
                                phi_4571_ = (_e288 - (_e227 * i32(floor((f32(_e288) / f32(_e227))))));
                                break;
                            } else {
                                phi_4571_ = _e288;
                                break;
                            }
                        }
                    }
                    let _e314 = phi_4571_;
                    let _e321 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e302.x, _e314)) & _e121) + _e117));
                    let _e322 = (_e191 + vec2<i32>(1i, 1i));
                    let _e326 = i32(clamp(f32(_e322.y), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e330 = local_4;
                            if _e330 {
                                phi_4730_ = (_e322.x - (_e210 * i32(floor((f32(_e322.x) / f32(_e210))))));
                                break;
                            } else {
                                phi_4730_ = _e322.x;
                                break;
                            }
                        }
                    }
                    let _e339 = phi_4730_;
                    let _e340 = vec2<i32>(_e339, _e326);
                    switch i32(0u) {
                        default: {
                            let _e343 = local_5;
                            if _e343 {
                                phi_4799_ = (_e326 - (_e227 * i32(floor((f32(_e326) / f32(_e227))))));
                                break;
                            } else {
                                phi_4799_ = _e326;
                                break;
                            }
                        }
                    }
                    let _e352 = phi_4799_;
                    let _e359 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e340.x, _e352)) & _e121) + _e117));
                    let _e360 = bitcast<i32>(_e182);
                    let _e365 = textureLoad(global_4, vec3<i32>(_e245.x, _e245.y, _e360).xy, _e360);
                    let _e370 = textureLoad(global_4, vec3<i32>(_e283.x, _e283.y, _e360).xy, _e360);
                    let _e375 = textureLoad(global_4, vec3<i32>(_e321.x, _e321.y, _e360).xy, _e360);
                    let _e380 = textureLoad(global_4, vec3<i32>(_e359.x, _e359.y, _e360).xy, _e360);
                    let _e382 = (_e188 - vec2<f32>(_e191));
                    let _e400 = mix((mix(_e365, _e375, vec4(_e382.x)) + ((_e370 - _e365) * _e382.y)), (mix(_e380, _e370, vec4((1f - _e382.x))) + ((_e375 - _e380) * (1f - _e382.y))), vec4(step(1f, (_e382.x + _e382.y))));
                    let _e401 = vec4(_e181);
                    local_8 = select(_e400, _e175, _e401);
                    local_9 = select(_e177, _e400, _e401);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e555 = local_8;
                    phi_3923_ = _e555;
                    let _e558 = local_9;
                    phi_3925_ = _e558;
                    phi_3927_ = (_e179 + 1u);
                }
            }
            if !(_e151) {
                let _e578 = local_10;
                phi_6579_ = _e578;
            } else {
                let _e409 = local_6;
                let _e411 = local_7;
                phi_6579_ = mix(_e409, _e411, vec4(fract(_e172)));
            }
            let _e414 = phi_6579_;
            phi_6594_ = _e414;
            if ((_e129 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e414.x, _e414.y, _e414.z, select(0f, 1f, ((i32((round((_e414.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e431 = phi_6594_;
            let _e435 = global.member[_e71].member;
            let _e438 = fma(_e431.xyz, _e62.xyz, vec3<f32>(0f, 0f, 0f));
            let _e440 = fma(0f, 0f, _e431.w);
            let _e442 = fma(2.0078433f, step(_e440, -0.50392157f), _e440);
            let _e444 = fma(-2.0078433f, step(1.5039216f, _e442), _e442);
            let _e447 = fma(2.0078433f, step(_e438.x, -0.50392157f), _e438.x);
            let _e452 = fma(2.0078433f, step(_e438.y, -0.50392157f), _e438.y);
            let _e457 = fma(2.0078433f, step(_e438.z, -0.50392157f), _e438.z);
            let _e463 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e447), _e447), fma(-2.0078433f, step(1.5039216f, _e452), _e452), fma(-2.0078433f, step(1.5039216f, _e457), _e457), _e444).xyz, _e435.xyz, vec3<f32>(0f, 0f, 0f));
            let _e464 = fma(0f, 0f, _e444);
            let _e467 = fma(2.0078433f, step(_e463.x, -0.50392157f), _e463.x);
            let _e473 = fma(2.0078433f, step(_e463.y, -0.50392157f), _e463.y);
            let _e479 = fma(2.0078433f, step(_e463.z, -0.50392157f), _e463.z);
            let _e484 = fma(2.0078433f, step(_e464, -0.50392157f), _e464);
            let _e488 = clamp(fma(-2.0078433f, step(1.5039216f, _e484), _e484), 0f, 1f);
            let _e492 = global.member[_e71].member_4;
            let _e503 = ((((_e492.xyz * _e62.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e467), _e467), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e473), _e473), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e479), _e479), 0f, 1f), _e484).xyz * (1f - _e62.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e507 = vec4<f32>(_e503.x, _e503.y, _e503.z, _e488);
            let _e512 = vec4<f32>(_e507.x, _e507.y, _e507.z, _e488);
            let _e516 = global_3.member[_e63].member_4;
            phi_11533_ = _e512;
            if (_e516 > 0u) {
                let _e537 = (f32(((_e516 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e512, vec4<f32>((f32(((_e516 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e516 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e516 >> u32(8u)) & 255u)) * 0.003921569f), _e537), vec4(_e537));
            }
            let _e542 = phi_11533_;
            phi_11534_ = _e542;
            phi_11535_ = true;
            break;
        }
    }
    let _e544 = phi_11534_;
    let _e546 = phi_11535_;
    if !(_e546) {
        discard;
    }
    global_9 = _e544;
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
