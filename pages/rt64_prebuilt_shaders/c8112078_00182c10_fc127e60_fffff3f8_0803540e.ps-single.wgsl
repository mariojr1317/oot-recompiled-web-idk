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
                local_6 = _e187;
                local_7 = _e185;
                local_10 = _e187;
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
                    let _e229 = i32(clamp(f32(_e201.y), 0f, _e227));
                    let _e233 = i32(round((f32(_e86) * _e199.x)));
                    switch i32(0u) {
                        default: {
                            let _e235 = (_e233 != 0i);
                            local = _e235;
                            local_2 = _e235;
                            local_4 = _e235;
                            if _e235 {
                                phi_4046_ = (_e215 - (_e233 * i32(floor((f32(_e215) / f32(_e233))))));
                                break;
                            } else {
                                phi_4046_ = _e215;
                                break;
                            }
                        }
                    }
                    let _e244 = phi_4046_;
                    let _e248 = i32(round((f32(_e90) * _e199.y)));
                    switch i32(0u) {
                        default: {
                            let _e250 = (_e248 != 0i);
                            local_1 = _e250;
                            local_3 = _e250;
                            local_5 = _e250;
                            if _e250 {
                                phi_4115_ = (_e229 - (_e248 * i32(floor((f32(_e229) / f32(_e248))))));
                                break;
                            } else {
                                phi_4115_ = _e229;
                                break;
                            }
                        }
                    }
                    let _e259 = phi_4115_;
                    let _e264 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e244, _e259)) & _e131) + _e127));
                    let _e265 = (_e201 + vec2<i32>(0i, 1i));
                    let _e269 = i32(clamp(f32(_e265.x), 0f, _e213));
                    let _e273 = i32(clamp(f32(_e265.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e276 = local;
                            if _e276 {
                                phi_4274_ = (_e269 - (_e233 * i32(floor((f32(_e269) / f32(_e233))))));
                                break;
                            } else {
                                phi_4274_ = _e269;
                                break;
                            }
                        }
                    }
                    let _e285 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e288 = local_1;
                            if _e288 {
                                phi_4343_ = (_e273 - (_e248 * i32(floor((f32(_e273) / f32(_e248))))));
                                break;
                            } else {
                                phi_4343_ = _e273;
                                break;
                            }
                        }
                    }
                    let _e297 = phi_4343_;
                    let _e302 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e285, _e297)) & _e131) + _e127));
                    let _e303 = (_e201 + vec2<i32>(1i, 0i));
                    let _e307 = i32(clamp(f32(_e303.x), 0f, _e213));
                    let _e311 = i32(clamp(f32(_e303.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e314 = local_2;
                            if _e314 {
                                phi_4502_ = (_e307 - (_e233 * i32(floor((f32(_e307) / f32(_e233))))));
                                break;
                            } else {
                                phi_4502_ = _e307;
                                break;
                            }
                        }
                    }
                    let _e323 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e326 = local_3;
                            if _e326 {
                                phi_4571_ = (_e311 - (_e248 * i32(floor((f32(_e311) / f32(_e248))))));
                                break;
                            } else {
                                phi_4571_ = _e311;
                                break;
                            }
                        }
                    }
                    let _e335 = phi_4571_;
                    let _e340 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e323, _e335)) & _e131) + _e127));
                    let _e341 = (_e201 + vec2<i32>(1i, 1i));
                    let _e345 = i32(clamp(f32(_e341.x), 0f, _e213));
                    let _e349 = i32(clamp(f32(_e341.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e352 = local_4;
                            if _e352 {
                                phi_4730_ = (_e345 - (_e233 * i32(floor((f32(_e345) / f32(_e233))))));
                                break;
                            } else {
                                phi_4730_ = _e345;
                                break;
                            }
                        }
                    }
                    let _e361 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e364 = local_5;
                            if _e364 {
                                phi_4799_ = (_e349 - (_e248 * i32(floor((f32(_e349) / f32(_e248))))));
                                break;
                            } else {
                                phi_4799_ = _e349;
                                break;
                            }
                        }
                    }
                    let _e373 = phi_4799_;
                    let _e378 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e361, _e373)) & _e131) + _e127));
                    let _e379 = bitcast<i32>(_e192);
                    let _e384 = textureLoad(global_4, vec3<i32>(_e264.x, _e264.y, _e379).xy, _e379);
                    let _e389 = textureLoad(global_4, vec3<i32>(_e302.x, _e302.y, _e379).xy, _e379);
                    let _e394 = textureLoad(global_4, vec3<i32>(_e340.x, _e340.y, _e379).xy, _e379);
                    let _e399 = textureLoad(global_4, vec3<i32>(_e378.x, _e378.y, _e379).xy, _e379);
                    let _e401 = (_e198 - vec2<f32>(_e201));
                    let _e419 = mix((mix(_e384, _e394, vec4(_e401.x)) + ((_e389 - _e384) * _e401.y)), (mix(_e399, _e389, vec4((1f - _e401.x))) + ((_e394 - _e399) * (1f - _e401.y))), vec4(step(1f, (_e401.x + _e401.y))));
                    let _e420 = vec4(_e191);
                    local_8 = select(_e419, _e185, _e420);
                    local_9 = select(_e187, _e419, _e420);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e569 = local_8;
                    phi_3923_ = _e569;
                    let _e572 = local_9;
                    phi_3925_ = _e572;
                    phi_3927_ = (_e189 + 1u);
                }
            }
            if !(_e161) {
                let _e592 = local_10;
                phi_6579_ = _e592;
            } else {
                let _e428 = local_6;
                let _e430 = local_7;
                phi_6579_ = mix(_e428, _e430, vec4(fract(_e182)));
            }
            let _e433 = phi_6579_;
            phi_6594_ = _e433;
            if ((_e139 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e433.x, _e433.y, _e433.z, select(0f, 1f, ((i32((round((_e433.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e450 = phi_6594_;
            let _e454 = global.member[_e77].member;
            let _e457 = fma(_e450.xyz, _e68.xyz, vec3<f32>(0f, 0f, 0f));
            let _e459 = fma(0f, 0f, _e450.w);
            let _e461 = fma(2.0078433f, step(_e459, -0.50392157f), _e459);
            let _e466 = fma(2.0078433f, step(_e457.x, -1.0039216f), _e457.x);
            let _e471 = fma(2.0078433f, step(_e457.y, -1.0039216f), _e457.y);
            let _e476 = fma(2.0078433f, step(_e457.z, -1.0039216f), _e457.z);
            let _e482 = fma(_e454.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e466), _e466), fma(-2.0078433f, step(1.0039216f, _e471), _e471), fma(-2.0078433f, step(1.0039216f, _e476), _e476), fma(-2.0078433f, step(1.5039216f, _e461), _e461)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e485 = fma(2.0078433f, step(_e482.x, -0.50392157f), _e482.x);
            let _e491 = fma(2.0078433f, step(_e482.y, -0.50392157f), _e482.y);
            let _e497 = fma(2.0078433f, step(_e482.z, -0.50392157f), _e482.z);
            let _e505 = global.member[_e77].member_4;
            let _e516 = ((((_e505.xyz * _e68.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e485), _e485), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f), f32()).xyz * (1f - _e68.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e520 = vec4<f32>(_e516.x, _e516.y, _e516.z, 1f);
            let _e526 = vec4<f32>(_e520.x, _e520.y, _e520.z, min(0.03137255f, 0.02745098f));
            let _e530 = global_3.member[_e69].member_4;
            phi_11533_ = _e526;
            if (_e530 > 0u) {
                let _e551 = (f32(((_e530 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e526, vec4<f32>((f32(((_e530 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e530 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e530 >> u32(8u)) & 255u)) * 0.003921569f), _e551), vec4(_e551));
            }
            let _e556 = phi_11533_;
            phi_11534_ = _e556;
            phi_11535_ = true;
            break;
        }
    }
    let _e558 = phi_11534_;
    let _e560 = phi_11535_;
    if !(_e560) {
        discard;
    }
    global_9 = _e558;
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
