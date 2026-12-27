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

struct type_29 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_31 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: vec2<f32>,
    member_5: vec2<f32>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
    @builtin(frag_depth) member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_5: type_29;
var<immediate> global_6: type_31;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: f32 = 0f;

fn function_() {
    var local: array<f32, 4>;
    var phi_586_: bool;
    var phi_593_: f32;
    var phi_595_: f32;
    var phi_598_: u32;
    var phi_616_: f32;
    var phi_621_: bool;
    var phi_630_: bool;
    var phi_636_: f32;
    var phi_596_: f32;
    var phi_3844_: vec2<f32>;
    var phi_3850_: vec2<f32>;
    var phi_3955_: u32;
    var phi_3956_: u32;
    var phi_3957_: f32;
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var phi_4090_: i32;
    var phi_4159_: i32;
    var local_1: bool;
    var phi_4318_: i32;
    var local_2: bool;
    var phi_4387_: i32;
    var local_3: bool;
    var phi_4546_: i32;
    var local_4: bool;
    var phi_4615_: i32;
    var local_5: bool;
    var phi_4774_: i32;
    var local_6: bool;
    var phi_4843_: i32;
    var local_7: vec4<f32>;
    var local_8: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6638_: vec4<f32>;
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_9: f32;
    var local_10: vec4<f32>;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: f32;

    let _e71 = global_7;
    let _e72 = global_8;
    let _e73 = global_10;
    switch i32(0u) {
        default: {
            let _e76 = dpdx(_e71.z);
            let _e77 = dpdy(_e71.z);
            let _e78 = dpdx(_e72);
            let _e79 = dpdy(_e72);
            let _e83 = global_3.member[_e73].member;
            if (_e71.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e90 = global_5.member_1[1i];
            let _e92 = max(_e71.z, 0f);
            let _e94 = global_6.member_1;
            let _e95 = (_e94 != 0u);
            let _e99 = global.member[_e83].member_7;
            phi_586_ = false;
            if (_e99 != 0i) {
                phi_586_ = !(_e95);
            }
            let _e103 = phi_586_;
            let _e104 = select(((abs(_e76) + abs(_e77)) * _e90), 0f, _e103);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e95 {
                phi_593_ = (_e92 + _e104);
            } else {
                phi_593_ = (_e92 - _e104);
            }
            let _e108 = phi_593_;
            phi_595_ = _e108;
            phi_598_ = 0u;
            loop {
                let _e110 = phi_595_;
                let _e112 = phi_598_;
                local_13 = _e110;
                if (_e112 < 4u) {
                    let _e118 = (0.0005f / f32((1u << u32((_e112 & 31u)))));
                    let _e120 = local[_e112];
                    if (_e112 < 3u) {
                        let _e124 = local[(_e112 + 1u)];
                        phi_616_ = _e124;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e126 = phi_616_;
                    phi_621_ = false;
                    if _e95 {
                        phi_621_ = ((_e92 + _e118) >= _e120);
                    }
                    let _e130 = phi_621_;
                    if _e130 {
                        phi_596_ = max(_e110, min((_e92 + _e118), bitcast<f32>((bitcast<u32>(_e126) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e95) {
                            phi_630_ = ((_e92 - _e118) < _e126);
                        }
                        let _e135 = phi_630_;
                        phi_636_ = _e110;
                        if _e135 {
                            phi_636_ = min(_e110, max((_e92 - _e118), _e120));
                        }
                        let _e140 = phi_636_;
                        phi_596_ = _e140;
                    }
                    let _e148 = phi_596_;
                    local_9 = _e148;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e632 = local_9;
                    phi_595_ = _e632;
                    phi_598_ = (_e112 + 1u);
                }
            }
            let _e153 = global_3.member[_e73].member_2;
            let _e157 = global_1.member[_e153].member_5;
            let _e161 = global_1.member[_e153].member_6;
            let _e165 = global_1.member[_e153].member_7;
            let _e169 = global_1.member[_e153].member_8;
            let _e173 = global_1.member[_e153].member_9;
            let _e177 = global_1.member[_e153].member_10;
            let _e181 = global_1.member[_e153].member_11;
            let _e185 = global_1.member[_e153].member_12;
            let _e186 = global_3.member[_e73].member_2;
            let _e190 = global_2.member[_e186].member;
            let _e194 = global_2.member[_e186].member_1;
            let _e198 = global_2.member[_e186].member_2;
            let _e202 = global_2.member[_e186].member_3;
            let _e206 = global_2.member[_e186].member_4;
            let _e210 = global_2.member[_e186].member_6;
            let _e215 = ((_e72 * 1f) * vec2<f32>(_e165, _e169));
            phi_3844_ = _e215;
            if !(((_e210 & 2u) != 0u)) {
                phi_3844_ = (round((_e215 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e221 = phi_3844_;
            phi_3850_ = _e221;
            if ((_e210 & 32u) != 0u) {
                phi_3850_ = (_e221 + vec2<f32>(0.5f, 0.5f));
            }
            let _e226 = phi_3850_;
            let _e232 = ((_e210 & 16u) != 0u);
            if _e232 {
                let _e233 = (_e78 * _e194);
                let _e234 = (_e79 * _e194);
                let _e239 = fma(0.5f, log2(max(dot(_e233, _e233), dot(_e234, _e234))), -0.25f);
                let _e241 = (_e206.z - 1f);
                let _e242 = floor(_e239);
                phi_3955_ = u32(min(_e242, _e241));
                phi_3956_ = u32(min((_e242 + 1f), _e241));
                phi_3957_ = _e239;
            } else {
                phi_3955_ = 0u;
                phi_3956_ = 0u;
                phi_3957_ = f32();
            }
            let _e249 = phi_3955_;
            let _e251 = phi_3956_;
            let _e253 = phi_3957_;
            phi_3967_ = vec4<f32>();
            phi_3969_ = vec4<f32>();
            phi_3971_ = 0u;
            loop {
                let _e256 = phi_3967_;
                let _e258 = phi_3969_;
                let _e260 = phi_3971_;
                local_7 = _e258;
                local_8 = _e256;
                local_12 = _e258;
                if (_e260 < select(1u, 2u, _e232)) {
                    let _e262 = (_e260 == 0u);
                    let _e263 = select(_e251, _e249, _e262);
                    let _e268 = vec2(f32((1u << u32((_e263 & 31u)))));
                    let _e269 = (fma(_e226, _e194, ((vec2<f32>(_e173, _e177) * _e190) * vec2<f32>(-0.25f, -0.25f))) / _e268);
                    let _e270 = (_e194 / _e268);
                    let _e272 = vec2<i32>(floor(_e269));
                    let _e284 = (fma(round((_e270.x * _e181)), 0.25f, (round((_e270.x * _e173)) * -0.25f)) + round((_e270.x - 1f)));
                    let _e286 = i32(clamp(f32(_e272.x), 0f, _e284));
                    let _e298 = (fma(round((_e270.y * _e185)), 0.25f, (round((_e270.y * _e177)) * -0.25f)) + round((_e270.y - 1f)));
                    let _e300 = i32(clamp(f32(_e272.y), 0f, _e298));
                    let _e304 = i32(round((f32(_e157) * _e270.x)));
                    switch i32(0u) {
                        default: {
                            let _e306 = (_e304 != 0i);
                            local_1 = _e306;
                            local_3 = _e306;
                            local_5 = _e306;
                            if _e306 {
                                phi_4090_ = (_e286 - (_e304 * i32(floor((f32(_e286) / f32(_e304))))));
                                break;
                            } else {
                                phi_4090_ = _e286;
                                break;
                            }
                        }
                    }
                    let _e315 = phi_4090_;
                    let _e319 = i32(round((f32(_e161) * _e270.y)));
                    switch i32(0u) {
                        default: {
                            let _e321 = (_e319 != 0i);
                            local_2 = _e321;
                            local_4 = _e321;
                            local_6 = _e321;
                            if _e321 {
                                phi_4159_ = (_e300 - (_e319 * i32(floor((f32(_e300) / f32(_e319))))));
                                break;
                            } else {
                                phi_4159_ = _e300;
                                break;
                            }
                        }
                    }
                    let _e330 = phi_4159_;
                    let _e335 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e315, _e330)) & _e202) + _e198));
                    let _e336 = (_e272 + vec2<i32>(0i, 1i));
                    let _e340 = i32(clamp(f32(_e336.x), 0f, _e284));
                    let _e344 = i32(clamp(f32(_e336.y), 0f, _e298));
                    switch i32(0u) {
                        default: {
                            let _e347 = local_1;
                            if _e347 {
                                phi_4318_ = (_e340 - (_e304 * i32(floor((f32(_e340) / f32(_e304))))));
                                break;
                            } else {
                                phi_4318_ = _e340;
                                break;
                            }
                        }
                    }
                    let _e356 = phi_4318_;
                    switch i32(0u) {
                        default: {
                            let _e359 = local_2;
                            if _e359 {
                                phi_4387_ = (_e344 - (_e319 * i32(floor((f32(_e344) / f32(_e319))))));
                                break;
                            } else {
                                phi_4387_ = _e344;
                                break;
                            }
                        }
                    }
                    let _e368 = phi_4387_;
                    let _e373 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e356, _e368)) & _e202) + _e198));
                    let _e374 = (_e272 + vec2<i32>(1i, 0i));
                    let _e378 = i32(clamp(f32(_e374.x), 0f, _e284));
                    let _e382 = i32(clamp(f32(_e374.y), 0f, _e298));
                    switch i32(0u) {
                        default: {
                            let _e385 = local_3;
                            if _e385 {
                                phi_4546_ = (_e378 - (_e304 * i32(floor((f32(_e378) / f32(_e304))))));
                                break;
                            } else {
                                phi_4546_ = _e378;
                                break;
                            }
                        }
                    }
                    let _e394 = phi_4546_;
                    switch i32(0u) {
                        default: {
                            let _e397 = local_4;
                            if _e397 {
                                phi_4615_ = (_e382 - (_e319 * i32(floor((f32(_e382) / f32(_e319))))));
                                break;
                            } else {
                                phi_4615_ = _e382;
                                break;
                            }
                        }
                    }
                    let _e406 = phi_4615_;
                    let _e411 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e394, _e406)) & _e202) + _e198));
                    let _e412 = (_e272 + vec2<i32>(1i, 1i));
                    let _e416 = i32(clamp(f32(_e412.x), 0f, _e284));
                    let _e420 = i32(clamp(f32(_e412.y), 0f, _e298));
                    switch i32(0u) {
                        default: {
                            let _e423 = local_5;
                            if _e423 {
                                phi_4774_ = (_e416 - (_e304 * i32(floor((f32(_e416) / f32(_e304))))));
                                break;
                            } else {
                                phi_4774_ = _e416;
                                break;
                            }
                        }
                    }
                    let _e432 = phi_4774_;
                    switch i32(0u) {
                        default: {
                            let _e435 = local_6;
                            if _e435 {
                                phi_4843_ = (_e420 - (_e319 * i32(floor((f32(_e420) / f32(_e319))))));
                                break;
                            } else {
                                phi_4843_ = _e420;
                                break;
                            }
                        }
                    }
                    let _e444 = phi_4843_;
                    let _e449 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e432, _e444)) & _e202) + _e198));
                    let _e450 = bitcast<i32>(_e263);
                    let _e455 = textureLoad(global_4, vec3<i32>(_e335.x, _e335.y, _e450).xy, _e450);
                    let _e460 = textureLoad(global_4, vec3<i32>(_e373.x, _e373.y, _e450).xy, _e450);
                    let _e465 = textureLoad(global_4, vec3<i32>(_e411.x, _e411.y, _e450).xy, _e450);
                    let _e470 = textureLoad(global_4, vec3<i32>(_e449.x, _e449.y, _e450).xy, _e450);
                    let _e472 = (_e269 - vec2<f32>(_e272));
                    let _e490 = mix((mix(_e455, _e465, vec4(_e472.x)) + ((_e460 - _e455) * _e472.y)), (mix(_e470, _e460, vec4((1f - _e472.x))) + ((_e465 - _e470) * (1f - _e472.y))), vec4(step(1f, (_e472.x + _e472.y))));
                    let _e491 = vec4(_e262);
                    local_10 = select(_e490, _e256, _e491);
                    local_11 = select(_e258, _e490, _e491);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e646 = local_10;
                    phi_3967_ = _e646;
                    let _e649 = local_11;
                    phi_3969_ = _e649;
                    phi_3971_ = (_e260 + 1u);
                }
            }
            if !(_e232) {
                let _e669 = local_12;
                phi_6623_ = _e669;
            } else {
                let _e499 = local_7;
                let _e501 = local_8;
                phi_6623_ = mix(_e499, _e501, vec4(fract(_e253)));
            }
            let _e504 = phi_6623_;
            phi_6638_ = _e504;
            if ((_e210 & 1u) != 0u) {
                phi_6638_ = vec4<f32>(_e504.x, _e504.y, _e504.z, select(0f, 1f, ((i32((round((_e504.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e521 = phi_6638_;
            let _e525 = global.member[_e83].member;
            let _e528 = fma(_e525.xyz, _e521.xyz, vec3<f32>(0f, 0f, 0f));
            let _e531 = fma(_e521.w, _e525.w, 0f);
            let _e533 = fma(2.0078433f, step(_e531, -0.50392157f), _e531);
            let _e535 = fma(-2.0078433f, step(1.5039216f, _e533), _e533);
            let _e538 = fma(2.0078433f, step(_e528.x, -0.50392157f), _e528.x);
            let _e543 = fma(2.0078433f, step(_e528.y, -0.50392157f), _e528.y);
            let _e548 = fma(2.0078433f, step(_e528.z, -0.50392157f), _e528.z);
            let _e553 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e538), _e538), fma(-2.0078433f, step(1.5039216f, _e543), _e543), fma(-2.0078433f, step(1.5039216f, _e548), _e548), _e535).xyz);
            let _e554 = fma(0f, 0f, _e535);
            let _e557 = fma(2.0078433f, step(_e553.x, -0.50392157f), _e553.x);
            let _e563 = fma(2.0078433f, step(_e553.y, -0.50392157f), _e553.y);
            let _e569 = fma(2.0078433f, step(_e553.z, -0.50392157f), _e553.z);
            let _e574 = fma(2.0078433f, step(_e554, -0.50392157f), _e554);
            let _e577 = clamp(fma(-2.0078433f, step(1.5039216f, _e574), _e574), 0f, 1f);
            let _e578 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e557), _e557), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e563), _e563), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e569), _e569), 0f, 1f), _e577);
            let _e588 = vec4<f32>(_e578.x, _e578.y, _e578.z, 0f);
            let _e592 = global_3.member[_e73].member_4;
            phi_11572_ = _e588;
            if (_e592 > 0u) {
                let _e613 = (f32(((_e592 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e588, vec4<f32>((f32(((_e592 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e592 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e592 >> u32(8u)) & 255u)) * 0.003921569f), _e613), vec4(_e613));
            }
            let _e618 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e577);
            phi_11574_ = _e618;
            let _e676 = local_13;
            phi_11575_ = _e676;
            phi_11576_ = true;
            break;
        }
    }
    let _e620 = phi_11573_;
    let _e622 = phi_11574_;
    let _e624 = phi_11575_;
    let _e626 = phi_11576_;
    if !(_e626) {
        discard;
    }
    global_11 = _e622;
    global_12 = _e620;
    global_13 = _e624;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e11 = global_11;
    let _e12 = global_12;
    let _e13 = global_13;
    return FragmentOutput(_e11, _e12, _e13);
}
