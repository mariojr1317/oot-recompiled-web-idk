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
    @location(0) member: vec4<f32>,
    @builtin(frag_depth) member_1: f32,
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
var<private> global_12: f32 = 0f;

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
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
    var local_9: f32;
    var local_10: vec4<f32>;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: f32;

    let _e71 = global_7;
    let _e72 = global_8;
    let _e73 = global_9;
    let _e74 = global_10;
    switch i32(0u) {
        default: {
            let _e77 = dpdx(_e71.z);
            let _e78 = dpdy(_e71.z);
            let _e79 = dpdx(_e72);
            let _e80 = dpdy(_e72);
            let _e84 = global_3.member[_e74].member;
            if (_e71.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e91 = global_5.member_1[1i];
            let _e93 = max(_e71.z, 0f);
            let _e95 = global_6.member_1;
            let _e96 = (_e95 != 0u);
            let _e100 = global.member[_e84].member_7;
            phi_586_ = false;
            if (_e100 != 0i) {
                phi_586_ = !(_e96);
            }
            let _e104 = phi_586_;
            let _e105 = select(((abs(_e77) + abs(_e78)) * _e91), 0f, _e104);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e96 {
                phi_593_ = (_e93 + _e105);
            } else {
                phi_593_ = (_e93 - _e105);
            }
            let _e109 = phi_593_;
            phi_595_ = _e109;
            phi_598_ = 0u;
            loop {
                let _e111 = phi_595_;
                let _e113 = phi_598_;
                local_13 = _e111;
                if (_e113 < 4u) {
                    let _e119 = (0.0005f / f32((1u << u32((_e113 & 31u)))));
                    let _e121 = local[_e113];
                    if (_e113 < 3u) {
                        let _e125 = local[(_e113 + 1u)];
                        phi_616_ = _e125;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e127 = phi_616_;
                    phi_621_ = false;
                    if _e96 {
                        phi_621_ = ((_e93 + _e119) >= _e121);
                    }
                    let _e131 = phi_621_;
                    if _e131 {
                        phi_596_ = max(_e111, min((_e93 + _e119), bitcast<f32>((bitcast<u32>(_e127) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e96) {
                            phi_630_ = ((_e93 - _e119) < _e127);
                        }
                        let _e136 = phi_630_;
                        phi_636_ = _e111;
                        if _e136 {
                            phi_636_ = min(_e111, max((_e93 - _e119), _e121));
                        }
                        let _e141 = phi_636_;
                        phi_596_ = _e141;
                    }
                    let _e149 = phi_596_;
                    local_9 = _e149;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e645 = local_9;
                    phi_595_ = _e645;
                    phi_598_ = (_e113 + 1u);
                }
            }
            let _e154 = global_3.member[_e74].member_2;
            let _e158 = global_1.member[_e154].member_5;
            let _e162 = global_1.member[_e154].member_6;
            let _e166 = global_1.member[_e154].member_7;
            let _e170 = global_1.member[_e154].member_8;
            let _e174 = global_1.member[_e154].member_9;
            let _e178 = global_1.member[_e154].member_10;
            let _e182 = global_1.member[_e154].member_11;
            let _e186 = global_1.member[_e154].member_12;
            let _e187 = global_3.member[_e74].member_2;
            let _e191 = global_2.member[_e187].member;
            let _e195 = global_2.member[_e187].member_1;
            let _e199 = global_2.member[_e187].member_2;
            let _e203 = global_2.member[_e187].member_3;
            let _e207 = global_2.member[_e187].member_4;
            let _e211 = global_2.member[_e187].member_6;
            let _e216 = ((_e72 * 1f) * vec2<f32>(_e166, _e170));
            phi_3844_ = _e216;
            if !(((_e211 & 2u) != 0u)) {
                phi_3844_ = (round((_e216 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e222 = phi_3844_;
            phi_3850_ = _e222;
            if ((_e211 & 32u) != 0u) {
                phi_3850_ = (_e222 + vec2<f32>(0.5f, 0.5f));
            }
            let _e227 = phi_3850_;
            let _e233 = ((_e211 & 16u) != 0u);
            if _e233 {
                let _e234 = (_e79 * _e195);
                let _e235 = (_e80 * _e195);
                let _e240 = fma(0.5f, log2(max(dot(_e234, _e234), dot(_e235, _e235))), -0.25f);
                let _e242 = (_e207.z - 1f);
                let _e243 = floor(_e240);
                phi_3955_ = u32(min(_e243, _e242));
                phi_3956_ = u32(min((_e243 + 1f), _e242));
                phi_3957_ = _e240;
            } else {
                phi_3955_ = 0u;
                phi_3956_ = 0u;
                phi_3957_ = f32();
            }
            let _e250 = phi_3955_;
            let _e252 = phi_3956_;
            let _e254 = phi_3957_;
            phi_3967_ = vec4<f32>();
            phi_3969_ = vec4<f32>();
            phi_3971_ = 0u;
            loop {
                let _e257 = phi_3967_;
                let _e259 = phi_3969_;
                let _e261 = phi_3971_;
                local_7 = _e259;
                local_8 = _e257;
                local_12 = _e259;
                if (_e261 < select(1u, 2u, _e233)) {
                    let _e263 = (_e261 == 0u);
                    let _e264 = select(_e252, _e250, _e263);
                    let _e269 = vec2(f32((1u << u32((_e264 & 31u)))));
                    let _e270 = (fma(_e227, _e195, ((vec2<f32>(_e174, _e178) * _e191) * vec2<f32>(-0.25f, -0.25f))) / _e269);
                    let _e271 = (_e195 / _e269);
                    let _e273 = vec2<i32>(floor(_e270));
                    let _e285 = (fma(round((_e271.x * _e182)), 0.25f, (round((_e271.x * _e174)) * -0.25f)) + round((_e271.x - 1f)));
                    let _e287 = i32(clamp(f32(_e273.x), 0f, _e285));
                    let _e299 = (fma(round((_e271.y * _e186)), 0.25f, (round((_e271.y * _e178)) * -0.25f)) + round((_e271.y - 1f)));
                    let _e301 = i32(clamp(f32(_e273.y), 0f, _e299));
                    let _e305 = i32(round((f32(_e158) * _e271.x)));
                    switch i32(0u) {
                        default: {
                            let _e307 = (_e305 != 0i);
                            local_1 = _e307;
                            local_3 = _e307;
                            local_5 = _e307;
                            if _e307 {
                                phi_4090_ = (_e287 - (_e305 * i32(floor((f32(_e287) / f32(_e305))))));
                                break;
                            } else {
                                phi_4090_ = _e287;
                                break;
                            }
                        }
                    }
                    let _e316 = phi_4090_;
                    let _e320 = i32(round((f32(_e162) * _e271.y)));
                    switch i32(0u) {
                        default: {
                            let _e322 = (_e320 != 0i);
                            local_2 = _e322;
                            local_4 = _e322;
                            local_6 = _e322;
                            if _e322 {
                                phi_4159_ = (_e301 - (_e320 * i32(floor((f32(_e301) / f32(_e320))))));
                                break;
                            } else {
                                phi_4159_ = _e301;
                                break;
                            }
                        }
                    }
                    let _e331 = phi_4159_;
                    let _e336 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e316, _e331)) & _e203) + _e199));
                    let _e337 = (_e273 + vec2<i32>(0i, 1i));
                    let _e341 = i32(clamp(f32(_e337.x), 0f, _e285));
                    let _e345 = i32(clamp(f32(_e337.y), 0f, _e299));
                    switch i32(0u) {
                        default: {
                            let _e348 = local_1;
                            if _e348 {
                                phi_4318_ = (_e341 - (_e305 * i32(floor((f32(_e341) / f32(_e305))))));
                                break;
                            } else {
                                phi_4318_ = _e341;
                                break;
                            }
                        }
                    }
                    let _e357 = phi_4318_;
                    switch i32(0u) {
                        default: {
                            let _e360 = local_2;
                            if _e360 {
                                phi_4387_ = (_e345 - (_e320 * i32(floor((f32(_e345) / f32(_e320))))));
                                break;
                            } else {
                                phi_4387_ = _e345;
                                break;
                            }
                        }
                    }
                    let _e369 = phi_4387_;
                    let _e374 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e357, _e369)) & _e203) + _e199));
                    let _e375 = (_e273 + vec2<i32>(1i, 0i));
                    let _e379 = i32(clamp(f32(_e375.x), 0f, _e285));
                    let _e383 = i32(clamp(f32(_e375.y), 0f, _e299));
                    switch i32(0u) {
                        default: {
                            let _e386 = local_3;
                            if _e386 {
                                phi_4546_ = (_e379 - (_e305 * i32(floor((f32(_e379) / f32(_e305))))));
                                break;
                            } else {
                                phi_4546_ = _e379;
                                break;
                            }
                        }
                    }
                    let _e395 = phi_4546_;
                    switch i32(0u) {
                        default: {
                            let _e398 = local_4;
                            if _e398 {
                                phi_4615_ = (_e383 - (_e320 * i32(floor((f32(_e383) / f32(_e320))))));
                                break;
                            } else {
                                phi_4615_ = _e383;
                                break;
                            }
                        }
                    }
                    let _e407 = phi_4615_;
                    let _e412 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e395, _e407)) & _e203) + _e199));
                    let _e413 = (_e273 + vec2<i32>(1i, 1i));
                    let _e417 = i32(clamp(f32(_e413.x), 0f, _e285));
                    let _e421 = i32(clamp(f32(_e413.y), 0f, _e299));
                    switch i32(0u) {
                        default: {
                            let _e424 = local_5;
                            if _e424 {
                                phi_4774_ = (_e417 - (_e305 * i32(floor((f32(_e417) / f32(_e305))))));
                                break;
                            } else {
                                phi_4774_ = _e417;
                                break;
                            }
                        }
                    }
                    let _e433 = phi_4774_;
                    switch i32(0u) {
                        default: {
                            let _e436 = local_6;
                            if _e436 {
                                phi_4843_ = (_e421 - (_e320 * i32(floor((f32(_e421) / f32(_e320))))));
                                break;
                            } else {
                                phi_4843_ = _e421;
                                break;
                            }
                        }
                    }
                    let _e445 = phi_4843_;
                    let _e450 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e433, _e445)) & _e203) + _e199));
                    let _e451 = bitcast<i32>(_e264);
                    let _e456 = textureLoad(global_4, vec3<i32>(_e336.x, _e336.y, _e451).xy, _e451);
                    let _e461 = textureLoad(global_4, vec3<i32>(_e374.x, _e374.y, _e451).xy, _e451);
                    let _e466 = textureLoad(global_4, vec3<i32>(_e412.x, _e412.y, _e451).xy, _e451);
                    let _e471 = textureLoad(global_4, vec3<i32>(_e450.x, _e450.y, _e451).xy, _e451);
                    let _e473 = (_e270 - vec2<f32>(_e273));
                    let _e491 = mix((mix(_e456, _e466, vec4(_e473.x)) + ((_e461 - _e456) * _e473.y)), (mix(_e471, _e461, vec4((1f - _e473.x))) + ((_e466 - _e471) * (1f - _e473.y))), vec4(step(1f, (_e473.x + _e473.y))));
                    let _e492 = vec4(_e263);
                    local_10 = select(_e491, _e257, _e492);
                    local_11 = select(_e259, _e491, _e492);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e659 = local_10;
                    phi_3967_ = _e659;
                    let _e662 = local_11;
                    phi_3969_ = _e662;
                    phi_3971_ = (_e261 + 1u);
                }
            }
            if !(_e233) {
                let _e682 = local_12;
                phi_6623_ = _e682;
            } else {
                let _e500 = local_7;
                let _e502 = local_8;
                phi_6623_ = mix(_e500, _e502, vec4(fract(_e254)));
            }
            let _e505 = phi_6623_;
            phi_6638_ = _e505;
            if ((_e211 & 1u) != 0u) {
                phi_6638_ = vec4<f32>(_e505.x, _e505.y, _e505.z, select(0f, 1f, ((i32((round((_e505.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e522 = phi_6638_;
            let _e526 = global.member[_e84].member;
            let _e529 = fma(_e522.xyz, _e73.xyz, vec3<f32>(0f, 0f, 0f));
            let _e531 = fma(0f, 0f, _e522.w);
            let _e533 = fma(2.0078433f, step(_e531, -0.50392157f), _e531);
            let _e535 = fma(-2.0078433f, step(1.5039216f, _e533), _e533);
            let _e538 = fma(2.0078433f, step(_e529.x, -0.50392157f), _e529.x);
            let _e543 = fma(2.0078433f, step(_e529.y, -0.50392157f), _e529.y);
            let _e548 = fma(2.0078433f, step(_e529.z, -0.50392157f), _e529.z);
            let _e554 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e538), _e538), fma(-2.0078433f, step(1.5039216f, _e543), _e543), fma(-2.0078433f, step(1.5039216f, _e548), _e548), _e535).xyz, _e526.xyz, vec3<f32>(0f, 0f, 0f));
            let _e555 = fma(0f, 0f, _e535);
            let _e558 = fma(2.0078433f, step(_e554.x, -0.50392157f), _e554.x);
            let _e564 = fma(2.0078433f, step(_e554.y, -0.50392157f), _e554.y);
            let _e570 = fma(2.0078433f, step(_e554.z, -0.50392157f), _e554.z);
            let _e575 = fma(2.0078433f, step(_e555, -0.50392157f), _e555);
            let _e579 = clamp(fma(-2.0078433f, step(1.5039216f, _e575), _e575), 0f, 1f);
            let _e583 = global.member[_e84].member_4;
            let _e594 = ((((_e583.xyz * _e73.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e558), _e558), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e564), _e564), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e570), _e570), 0f, 1f), _e575).xyz * (1f - _e73.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e598 = vec4<f32>(_e594.x, _e594.y, _e594.z, _e579);
            let _e603 = vec4<f32>(_e598.x, _e598.y, _e598.z, _e579);
            let _e607 = global_3.member[_e74].member_4;
            phi_11577_ = _e603;
            if (_e607 > 0u) {
                let _e628 = (f32(((_e607 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e603, vec4<f32>((f32(((_e607 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e607 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e607 >> u32(8u)) & 255u)) * 0.003921569f), _e628), vec4(_e628));
            }
            let _e633 = phi_11577_;
            phi_11578_ = _e633;
            let _e688 = local_13;
            phi_11579_ = _e688;
            phi_11580_ = true;
            break;
        }
    }
    let _e635 = phi_11578_;
    let _e637 = phi_11579_;
    let _e639 = phi_11580_;
    if !(_e639) {
        discard;
    }
    global_11 = _e635;
    global_12 = _e637;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e10 = global_11;
    let _e11 = global_12;
    return FragmentOutput(_e10, _e11);
}
