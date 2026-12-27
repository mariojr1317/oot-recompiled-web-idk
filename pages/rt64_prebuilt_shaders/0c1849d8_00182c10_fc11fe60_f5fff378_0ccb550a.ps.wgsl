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

struct type_31 {
    member: array<u32>,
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
@group(1) @binding(8)
var global_5: sampler;
@group(2) @binding(0)
var<storage> global_6: type_31;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4046_: i32;
    var phi_4115_: i32;
    var phi_4181_: vec2<i32>;
    var phi_4274_: i32;
    var phi_4343_: i32;
    var phi_4409_: vec2<i32>;
    var phi_4502_: i32;
    var phi_4571_: i32;
    var phi_4637_: vec2<i32>;
    var phi_4730_: i32;
    var phi_4799_: i32;
    var phi_4865_: vec2<i32>;
    var phi_5288_: vec4<f32>;
    var phi_5336_: vec4<f32>;
    var phi_5360_: vec4<f32>;
    var phi_5390_: vec4<f32>;
    var phi_5391_: vec4<f32>;
    var phi_5640_: vec4<f32>;
    var phi_5688_: vec4<f32>;
    var phi_5712_: vec4<f32>;
    var phi_5742_: vec4<f32>;
    var phi_5743_: vec4<f32>;
    var phi_5990_: vec4<f32>;
    var phi_6038_: vec4<f32>;
    var phi_6062_: vec4<f32>;
    var phi_6092_: vec4<f32>;
    var phi_6093_: vec4<f32>;
    var phi_6340_: vec4<f32>;
    var phi_6388_: vec4<f32>;
    var phi_6412_: vec4<f32>;
    var phi_6442_: vec4<f32>;
    var phi_6443_: vec4<f32>;
    var phi_3917_: vec4<f32>;
    var phi_3920_: vec4<f32>;
    var phi_3922_: vec4<f32>;
    var phi_6519_: vec4<f32>;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e76 = global_7;
    let _e77 = global_8;
    let _e78 = global_10;
    switch i32(0u) {
        default: {
            let _e81 = dpdx(_e77);
            let _e82 = dpdy(_e77);
            let _e86 = global_3.member[_e78].member;
            if (_e76.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e91 = global_3.member[_e78].member_2;
            let _e95 = global_1.member[_e91].member;
            let _e99 = global_1.member[_e91].member_1;
            let _e103 = global_1.member[_e91].member_2;
            let _e107 = global_1.member[_e91].member_3;
            let _e111 = global_1.member[_e91].member_4;
            let _e115 = global_1.member[_e91].member_5;
            let _e119 = global_1.member[_e91].member_6;
            let _e123 = global_1.member[_e91].member_7;
            let _e127 = global_1.member[_e91].member_8;
            let _e131 = global_1.member[_e91].member_9;
            let _e135 = global_1.member[_e91].member_10;
            let _e139 = global_1.member[_e91].member_11;
            let _e143 = global_1.member[_e91].member_12;
            let _e144 = global_3.member[_e78].member_2;
            let _e148 = global_2.member[_e144].member;
            let _e152 = global_2.member[_e144].member_1;
            let _e156 = global_2.member[_e144].member_2;
            let _e160 = global_2.member[_e144].member_3;
            let _e164 = global_2.member[_e144].member_4;
            let _e168 = global_2.member[_e144].member_5;
            let _e172 = global_2.member[_e144].member_6;
            switch i32(0u) {
                default: {
                    let _e178 = ((_e77 * 1f) * vec2<f32>(_e123, _e127));
                    phi_3800_ = _e178;
                    if !(((_e172 & 2u) != 0u)) {
                        phi_3800_ = (round((_e178 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e184 = phi_3800_;
                    phi_3806_ = _e184;
                    if ((_e172 & 32u) != 0u) {
                        phi_3806_ = (_e184 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e189 = phi_3806_;
                    let _e193 = fma(_e189, _e152, ((vec2<f32>(_e131, _e135) * _e148) * vec2<f32>(-0.25f, -0.25f)));
                    let _e195 = ((_e172 & 16u) != 0u);
                    if _e195 {
                        let _e196 = _e164.xy;
                        let _e198 = (_e196 / _e152);
                        let _e201 = textureSampleGrad(global_4, global_5, (_e193 / _e196), (_e81 / _e198), (_e82 / _e198));
                        phi_6595_ = _e201;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e204 = phi_3923_;
                        let _e206 = phi_3925_;
                        let _e208 = phi_3927_;
                        local = _e206;
                        local_1 = _e204;
                        local_4 = _e206;
                        if (_e208 < select(1u, 2u, _e195)) {
                            let _e212 = vec2<i32>(floor(_e193));
                            let _e214 = ((_e172 & 8u) != 0u);
                            let _e215 = !(_e214);
                            if _e215 {
                                let _e280 = vec2<i32>(_e164.xy);
                                phi_4181_ = vec2<i32>(clamp(_e212.x, 0i, (_e280.x - 1i)), clamp(_e212.y, 0i, (_e280.y - 1i)));
                            } else {
                                let _e229 = i32(clamp(f32(_e212.x), 0f, (fma(round((_e152.x * _e139)), 0.25f, (round((_e152.x * _e131)) * -0.25f)) + round((_e152.x - 1f)))));
                                let _e243 = i32(clamp(f32(_e212.y), 0f, (fma(round((_e152.y * _e143)), 0.25f, (round((_e152.y * _e135)) * -0.25f)) + round((_e152.y - 1f)))));
                                let _e247 = i32(round((f32(_e115) * _e152.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e247 != 0i) {
                                            phi_4046_ = (_e229 - (_e247 * i32(floor((f32(_e229) / f32(_e247))))));
                                            break;
                                        } else {
                                            phi_4046_ = _e229;
                                            break;
                                        }
                                    }
                                }
                                let _e258 = phi_4046_;
                                let _e262 = i32(round((f32(_e119) * _e152.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e262 != 0i) {
                                            phi_4115_ = (_e243 - (_e262 * i32(floor((f32(_e243) / f32(_e262))))));
                                            break;
                                        } else {
                                            phi_4115_ = _e243;
                                            break;
                                        }
                                    }
                                }
                                let _e273 = phi_4115_;
                                phi_4181_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e258, _e273)) & _e160) + _e156));
                            }
                            let _e291 = phi_4181_;
                            let _e292 = (_e212 + vec2<i32>(0i, 1i));
                            if _e215 {
                                let _e357 = vec2<i32>(_e164.xy);
                                phi_4409_ = vec2<i32>(clamp(_e292.x, 0i, (_e357.x - 1i)), clamp(_e292.y, 0i, (_e357.y - 1i)));
                            } else {
                                let _e306 = i32(clamp(f32(_e292.x), 0f, (fma(round((_e152.x * _e139)), 0.25f, (round((_e152.x * _e131)) * -0.25f)) + round((_e152.x - 1f)))));
                                let _e320 = i32(clamp(f32(_e292.y), 0f, (fma(round((_e152.y * _e143)), 0.25f, (round((_e152.y * _e135)) * -0.25f)) + round((_e152.y - 1f)))));
                                let _e324 = i32(round((f32(_e115) * _e152.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e324 != 0i) {
                                            phi_4274_ = (_e306 - (_e324 * i32(floor((f32(_e306) / f32(_e324))))));
                                            break;
                                        } else {
                                            phi_4274_ = _e306;
                                            break;
                                        }
                                    }
                                }
                                let _e335 = phi_4274_;
                                let _e339 = i32(round((f32(_e119) * _e152.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e339 != 0i) {
                                            phi_4343_ = (_e320 - (_e339 * i32(floor((f32(_e320) / f32(_e339))))));
                                            break;
                                        } else {
                                            phi_4343_ = _e320;
                                            break;
                                        }
                                    }
                                }
                                let _e350 = phi_4343_;
                                phi_4409_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e335, _e350)) & _e160) + _e156));
                            }
                            let _e368 = phi_4409_;
                            let _e369 = (_e212 + vec2<i32>(1i, 0i));
                            if _e215 {
                                let _e434 = vec2<i32>(_e164.xy);
                                phi_4637_ = vec2<i32>(clamp(_e369.x, 0i, (_e434.x - 1i)), clamp(_e369.y, 0i, (_e434.y - 1i)));
                            } else {
                                let _e383 = i32(clamp(f32(_e369.x), 0f, (fma(round((_e152.x * _e139)), 0.25f, (round((_e152.x * _e131)) * -0.25f)) + round((_e152.x - 1f)))));
                                let _e397 = i32(clamp(f32(_e369.y), 0f, (fma(round((_e152.y * _e143)), 0.25f, (round((_e152.y * _e135)) * -0.25f)) + round((_e152.y - 1f)))));
                                let _e401 = i32(round((f32(_e115) * _e152.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e401 != 0i) {
                                            phi_4502_ = (_e383 - (_e401 * i32(floor((f32(_e383) / f32(_e401))))));
                                            break;
                                        } else {
                                            phi_4502_ = _e383;
                                            break;
                                        }
                                    }
                                }
                                let _e412 = phi_4502_;
                                let _e416 = i32(round((f32(_e119) * _e152.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e416 != 0i) {
                                            phi_4571_ = (_e397 - (_e416 * i32(floor((f32(_e397) / f32(_e416))))));
                                            break;
                                        } else {
                                            phi_4571_ = _e397;
                                            break;
                                        }
                                    }
                                }
                                let _e427 = phi_4571_;
                                phi_4637_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e412, _e427)) & _e160) + _e156));
                            }
                            let _e445 = phi_4637_;
                            let _e446 = (_e212 + vec2<i32>(1i, 1i));
                            if _e215 {
                                let _e511 = vec2<i32>(_e164.xy);
                                phi_4865_ = vec2<i32>(clamp(_e446.x, 0i, (_e511.x - 1i)), clamp(_e446.y, 0i, (_e511.y - 1i)));
                            } else {
                                let _e460 = i32(clamp(f32(_e446.x), 0f, (fma(round((_e152.x * _e139)), 0.25f, (round((_e152.x * _e131)) * -0.25f)) + round((_e152.x - 1f)))));
                                let _e474 = i32(clamp(f32(_e446.y), 0f, (fma(round((_e152.y * _e143)), 0.25f, (round((_e152.y * _e135)) * -0.25f)) + round((_e152.y - 1f)))));
                                let _e478 = i32(round((f32(_e115) * _e152.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e478 != 0i) {
                                            phi_4730_ = (_e460 - (_e478 * i32(floor((f32(_e460) / f32(_e478))))));
                                            break;
                                        } else {
                                            phi_4730_ = _e460;
                                            break;
                                        }
                                    }
                                }
                                let _e489 = phi_4730_;
                                let _e493 = i32(round((f32(_e119) * _e152.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e493 != 0i) {
                                            phi_4799_ = (_e474 - (_e493 * i32(floor((f32(_e474) / f32(_e493))))));
                                            break;
                                        } else {
                                            phi_4799_ = _e474;
                                            break;
                                        }
                                    }
                                }
                                let _e504 = phi_4799_;
                                phi_4865_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e489, _e504)) & _e160) + _e156));
                            }
                            let _e522 = phi_4865_;
                            if _e214 {
                                let _e543 = bitcast<u32>(_e99);
                                let _e544 = bitcast<u32>(_e95);
                                let _e545 = bitcast<u32>(_e107);
                                let _e546 = bitcast<u32>(_e103);
                                let _e547 = bitcast<u32>(_e111);
                                let _e548 = (_e168 * 4096u);
                                let _e551 = ((_e291.y & 1i) != 0i);
                                let _e554 = ((_e291.x & 1i) != 0i);
                                let _e557 = ((_e544 == 0u) && (_e543 == 3u));
                                let _e560 = select(4095u, 2047u, (_e557 || false));
                                let _e564 = (bitcast<i32>(select(_e543, 2u, _e557)) & 31i);
                                let _e570 = ((bitcast<u32>(_e291.y) * _e546) + bitcast<u32>(((_e291.x << u32(_e564)) >> u32(1i))));
                                let _e572 = ((_e570 / _e546) * _e546);
                                let _e585 = (((select((_e545 + _e570), (((_e545 + _e572) + ((((_e570 - _e572) / 4u) ^ 1u) * 4u)) + (_e570 & 3u)), _e551) & _e560) | 0u) & 4095u);
                                let _e592 = global_6.member[((_e548 + (_e585 & 4294967292u)) >> u32(2u))];
                                let _e598 = ((_e592 >> u32((((_e585 & 3u) * 8u) & 31u))) & 255u);
                                let _e599 = (_e570 + 1u);
                                let _e601 = ((_e599 / _e546) * _e546);
                                let _e614 = (((select((_e545 + _e599), (((_e545 + _e601) + ((((_e599 - _e601) / 4u) ^ 1u) * 4u)) + (_e599 & 3u)), _e551) & _e560) | 0u) & 4095u);
                                let _e621 = global_6.member[((_e548 + (_e614 & 4294967292u)) >> u32(2u))];
                                let _e627 = ((_e621 >> u32((((_e614 & 3u) * 8u) & 31u))) & 255u);
                                let _e632 = ((_e598 >> u32((select(4u, 0u, _e554) & 31u))) & 15u);
                                let _e634 = select((_e570 + 2u), _e570, _e557);
                                let _e635 = select(0u, 2048u, _e557);
                                let _e637 = ((_e634 / _e546) * _e546);
                                let _e650 = (((select((_e545 + _e634), (((_e545 + _e637) + ((((_e634 - _e637) / 4u) ^ 1u) * 4u)) + (_e634 & 3u)), _e551) & _e560) | _e635) & 4095u);
                                let _e657 = global_6.member[((_e548 + (_e650 & 4294967292u)) >> u32(2u))];
                                let _e663 = ((_e657 >> u32((((_e650 & 3u) * 8u) & 31u))) & 255u);
                                let _e664 = (_e634 + 1u);
                                let _e666 = ((_e664 / _e546) * _e546);
                                let _e679 = (((select((_e545 + _e664), (((_e545 + _e666) + ((((_e664 - _e666) / 4u) ^ 1u) * 4u)) + (_e664 & 3u)), _e551) & _e560) | _e635) & 4095u);
                                let _e686 = global_6.member[((_e548 + (_e679 & 4294967292u)) >> u32(2u))];
                                let _e692 = ((_e686 >> u32((((_e679 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e543) {
                                    case 0: {
                                        switch i32(_e544) {
                                            case 2: {
                                                phi_5390_ = vec4((f32(((_e547 << u32(4u)) | _e632)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e823 = (_e632 & 14u);
                                                let _e833 = (f32((((_e823 << u32(4u)) | (_e823 << u32(1u))) | (_e823 >> u32(2u)))) * 0.003921569f);
                                                phi_5390_ = vec4<f32>(_e833, _e833, _e833, select(0f, 1f, ((_e632 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_5390_ = vec4((f32(((_e632 << u32(4u)) | _e632)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5390_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e845 = phi_5390_;
                                        phi_5391_ = _e845;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e544) {
                                            case 3: {
                                                let _e799 = ((_e598 >> u32(4u)) & 15u);
                                                let _e802 = ((_e598 >> u32(0u)) & 15u);
                                                let _e810 = (f32(((_e799 << u32(4u)) | _e799)) * 0.003921569f);
                                                phi_5360_ = vec4<f32>(_e810, _e810, _e810, (f32(((_e802 << u32(4u)) | _e802)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_5360_ = vec4((f32(_e598) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5360_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e815 = phi_5360_;
                                        phi_5391_ = _e815;
                                        break;
                                    }
                                    case 2: {
                                        let _e741 = (_e627 | (_e598 << u32(8u)));
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e759 = ((_e741 >> u32(11u)) & 31u);
                                                let _e762 = ((_e741 >> u32(6u)) & 31u);
                                                let _e765 = ((_e741 >> u32(1u)) & 31u);
                                                phi_5336_ = vec4<f32>((f32(((_e759 << u32(3u)) | (_e759 >> u32(2u)))) * 0.003921569f), (f32(((_e762 << u32(3u)) | (_e762 >> u32(2u)))) * 0.003921569f), (f32(((_e765 << u32(3u)) | (_e765 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e741 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e753 = (f32(((_e741 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_5336_ = vec4<f32>(_e753, _e753, _e753, (f32((_e741 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e744 = (f32(_e598) * 0.003921569f);
                                                let _e746 = (f32(_e627) * 0.003921569f);
                                                phi_5336_ = vec4<f32>(_e744, _e746, _e744, _e746);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5336_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e792 = phi_5336_;
                                        phi_5391_ = _e792;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e715 = ((((_e598 << u32(24u)) | (_e627 << u32(16u))) | (_e663 << u32(8u))) | _e692);
                                                phi_5288_ = vec4<f32>((f32(((_e715 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e715 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e715 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e715 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e697 = (f32(_e598) * 0.003921569f);
                                                let _e699 = (f32(_e627) * 0.003921569f);
                                                let _e702 = (f32(_e663) * 0.003921569f);
                                                let _e704 = (f32(_e692) * 0.003921569f);
                                                phi_5288_ = select(vec4<f32>(_e702, _e704, _e702, _e704), vec4<f32>(_e697, _e699, _e697, _e699), vec4(_e554));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5288_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e738 = phi_5288_;
                                        phi_5391_ = _e738;
                                        break;
                                    }
                                    default: {
                                        phi_5391_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e847 = phi_5391_;
                                let _e850 = ((_e368.y & 1i) != 0i);
                                let _e853 = ((_e368.x & 1i) != 0i);
                                let _e861 = ((bitcast<u32>(_e368.y) * _e546) + bitcast<u32>(((_e368.x << u32(_e564)) >> u32(1i))));
                                let _e863 = ((_e861 / _e546) * _e546);
                                let _e876 = (((select((_e545 + _e861), (((_e545 + _e863) + ((((_e861 - _e863) / 4u) ^ 1u) * 4u)) + (_e861 & 3u)), _e850) & _e560) | 0u) & 4095u);
                                let _e883 = global_6.member[((_e548 + (_e876 & 4294967292u)) >> u32(2u))];
                                let _e889 = ((_e883 >> u32((((_e876 & 3u) * 8u) & 31u))) & 255u);
                                let _e890 = (_e861 + 1u);
                                let _e892 = ((_e890 / _e546) * _e546);
                                let _e905 = (((select((_e545 + _e890), (((_e545 + _e892) + ((((_e890 - _e892) / 4u) ^ 1u) * 4u)) + (_e890 & 3u)), _e850) & _e560) | 0u) & 4095u);
                                let _e912 = global_6.member[((_e548 + (_e905 & 4294967292u)) >> u32(2u))];
                                let _e918 = ((_e912 >> u32((((_e905 & 3u) * 8u) & 31u))) & 255u);
                                let _e923 = ((_e889 >> u32((select(4u, 0u, _e853) & 31u))) & 15u);
                                let _e925 = select((_e861 + 2u), _e861, _e557);
                                let _e927 = ((_e925 / _e546) * _e546);
                                let _e940 = (((select((_e545 + _e925), (((_e545 + _e927) + ((((_e925 - _e927) / 4u) ^ 1u) * 4u)) + (_e925 & 3u)), _e850) & _e560) | _e635) & 4095u);
                                let _e947 = global_6.member[((_e548 + (_e940 & 4294967292u)) >> u32(2u))];
                                let _e953 = ((_e947 >> u32((((_e940 & 3u) * 8u) & 31u))) & 255u);
                                let _e954 = (_e925 + 1u);
                                let _e956 = ((_e954 / _e546) * _e546);
                                let _e969 = (((select((_e545 + _e954), (((_e545 + _e956) + ((((_e954 - _e956) / 4u) ^ 1u) * 4u)) + (_e954 & 3u)), _e850) & _e560) | _e635) & 4095u);
                                let _e976 = global_6.member[((_e548 + (_e969 & 4294967292u)) >> u32(2u))];
                                let _e982 = ((_e976 >> u32((((_e969 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e543) {
                                    case 0: {
                                        switch i32(_e544) {
                                            case 2: {
                                                phi_5742_ = vec4((f32(((_e547 << u32(4u)) | _e923)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1113 = (_e923 & 14u);
                                                let _e1123 = (f32((((_e1113 << u32(4u)) | (_e1113 << u32(1u))) | (_e1113 >> u32(2u)))) * 0.003921569f);
                                                phi_5742_ = vec4<f32>(_e1123, _e1123, _e1123, select(0f, 1f, ((_e923 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_5742_ = vec4((f32(((_e923 << u32(4u)) | _e923)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5742_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1135 = phi_5742_;
                                        phi_5743_ = _e1135;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e544) {
                                            case 3: {
                                                let _e1089 = ((_e889 >> u32(4u)) & 15u);
                                                let _e1092 = ((_e889 >> u32(0u)) & 15u);
                                                let _e1100 = (f32(((_e1089 << u32(4u)) | _e1089)) * 0.003921569f);
                                                phi_5712_ = vec4<f32>(_e1100, _e1100, _e1100, (f32(((_e1092 << u32(4u)) | _e1092)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_5712_ = vec4((f32(_e889) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5712_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1105 = phi_5712_;
                                        phi_5743_ = _e1105;
                                        break;
                                    }
                                    case 2: {
                                        let _e1031 = (_e918 | (_e889 << u32(8u)));
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1049 = ((_e1031 >> u32(11u)) & 31u);
                                                let _e1052 = ((_e1031 >> u32(6u)) & 31u);
                                                let _e1055 = ((_e1031 >> u32(1u)) & 31u);
                                                phi_5688_ = vec4<f32>((f32(((_e1049 << u32(3u)) | (_e1049 >> u32(2u)))) * 0.003921569f), (f32(((_e1052 << u32(3u)) | (_e1052 >> u32(2u)))) * 0.003921569f), (f32(((_e1055 << u32(3u)) | (_e1055 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1031 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1043 = (f32(((_e1031 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_5688_ = vec4<f32>(_e1043, _e1043, _e1043, (f32((_e1031 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1034 = (f32(_e889) * 0.003921569f);
                                                let _e1036 = (f32(_e918) * 0.003921569f);
                                                phi_5688_ = vec4<f32>(_e1034, _e1036, _e1034, _e1036);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5688_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1082 = phi_5688_;
                                        phi_5743_ = _e1082;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1005 = ((((_e889 << u32(24u)) | (_e918 << u32(16u))) | (_e953 << u32(8u))) | _e982);
                                                phi_5640_ = vec4<f32>((f32(((_e1005 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1005 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1005 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1005 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e987 = (f32(_e889) * 0.003921569f);
                                                let _e989 = (f32(_e918) * 0.003921569f);
                                                let _e992 = (f32(_e953) * 0.003921569f);
                                                let _e994 = (f32(_e982) * 0.003921569f);
                                                phi_5640_ = select(vec4<f32>(_e992, _e994, _e992, _e994), vec4<f32>(_e987, _e989, _e987, _e989), vec4(_e853));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5640_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1028 = phi_5640_;
                                        phi_5743_ = _e1028;
                                        break;
                                    }
                                    default: {
                                        phi_5743_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1137 = phi_5743_;
                                let _e1140 = ((_e445.y & 1i) != 0i);
                                let _e1143 = ((_e445.x & 1i) != 0i);
                                let _e1151 = ((bitcast<u32>(_e445.y) * _e546) + bitcast<u32>(((_e445.x << u32(_e564)) >> u32(1i))));
                                let _e1153 = ((_e1151 / _e546) * _e546);
                                let _e1166 = (((select((_e545 + _e1151), (((_e545 + _e1153) + ((((_e1151 - _e1153) / 4u) ^ 1u) * 4u)) + (_e1151 & 3u)), _e1140) & _e560) | 0u) & 4095u);
                                let _e1173 = global_6.member[((_e548 + (_e1166 & 4294967292u)) >> u32(2u))];
                                let _e1179 = ((_e1173 >> u32((((_e1166 & 3u) * 8u) & 31u))) & 255u);
                                let _e1180 = (_e1151 + 1u);
                                let _e1182 = ((_e1180 / _e546) * _e546);
                                let _e1195 = (((select((_e545 + _e1180), (((_e545 + _e1182) + ((((_e1180 - _e1182) / 4u) ^ 1u) * 4u)) + (_e1180 & 3u)), _e1140) & _e560) | 0u) & 4095u);
                                let _e1202 = global_6.member[((_e548 + (_e1195 & 4294967292u)) >> u32(2u))];
                                let _e1208 = ((_e1202 >> u32((((_e1195 & 3u) * 8u) & 31u))) & 255u);
                                let _e1213 = ((_e1179 >> u32((select(4u, 0u, _e1143) & 31u))) & 15u);
                                let _e1215 = select((_e1151 + 2u), _e1151, _e557);
                                let _e1217 = ((_e1215 / _e546) * _e546);
                                let _e1230 = (((select((_e545 + _e1215), (((_e545 + _e1217) + ((((_e1215 - _e1217) / 4u) ^ 1u) * 4u)) + (_e1215 & 3u)), _e1140) & _e560) | _e635) & 4095u);
                                let _e1237 = global_6.member[((_e548 + (_e1230 & 4294967292u)) >> u32(2u))];
                                let _e1243 = ((_e1237 >> u32((((_e1230 & 3u) * 8u) & 31u))) & 255u);
                                let _e1244 = (_e1215 + 1u);
                                let _e1246 = ((_e1244 / _e546) * _e546);
                                let _e1259 = (((select((_e545 + _e1244), (((_e545 + _e1246) + ((((_e1244 - _e1246) / 4u) ^ 1u) * 4u)) + (_e1244 & 3u)), _e1140) & _e560) | _e635) & 4095u);
                                let _e1266 = global_6.member[((_e548 + (_e1259 & 4294967292u)) >> u32(2u))];
                                let _e1272 = ((_e1266 >> u32((((_e1259 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e543) {
                                    case 0: {
                                        switch i32(_e544) {
                                            case 2: {
                                                phi_6092_ = vec4((f32(((_e547 << u32(4u)) | _e1213)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1403 = (_e1213 & 14u);
                                                let _e1413 = (f32((((_e1403 << u32(4u)) | (_e1403 << u32(1u))) | (_e1403 >> u32(2u)))) * 0.003921569f);
                                                phi_6092_ = vec4<f32>(_e1413, _e1413, _e1413, select(0f, 1f, ((_e1213 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_6092_ = vec4((f32(((_e1213 << u32(4u)) | _e1213)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6092_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1425 = phi_6092_;
                                        phi_6093_ = _e1425;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e544) {
                                            case 3: {
                                                let _e1379 = ((_e1179 >> u32(4u)) & 15u);
                                                let _e1382 = ((_e1179 >> u32(0u)) & 15u);
                                                let _e1390 = (f32(((_e1379 << u32(4u)) | _e1379)) * 0.003921569f);
                                                phi_6062_ = vec4<f32>(_e1390, _e1390, _e1390, (f32(((_e1382 << u32(4u)) | _e1382)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_6062_ = vec4((f32(_e1179) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6062_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1395 = phi_6062_;
                                        phi_6093_ = _e1395;
                                        break;
                                    }
                                    case 2: {
                                        let _e1321 = (_e1208 | (_e1179 << u32(8u)));
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1339 = ((_e1321 >> u32(11u)) & 31u);
                                                let _e1342 = ((_e1321 >> u32(6u)) & 31u);
                                                let _e1345 = ((_e1321 >> u32(1u)) & 31u);
                                                phi_6038_ = vec4<f32>((f32(((_e1339 << u32(3u)) | (_e1339 >> u32(2u)))) * 0.003921569f), (f32(((_e1342 << u32(3u)) | (_e1342 >> u32(2u)))) * 0.003921569f), (f32(((_e1345 << u32(3u)) | (_e1345 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1321 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1333 = (f32(((_e1321 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_6038_ = vec4<f32>(_e1333, _e1333, _e1333, (f32((_e1321 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1324 = (f32(_e1179) * 0.003921569f);
                                                let _e1326 = (f32(_e1208) * 0.003921569f);
                                                phi_6038_ = vec4<f32>(_e1324, _e1326, _e1324, _e1326);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6038_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1372 = phi_6038_;
                                        phi_6093_ = _e1372;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1295 = ((((_e1179 << u32(24u)) | (_e1208 << u32(16u))) | (_e1243 << u32(8u))) | _e1272);
                                                phi_5990_ = vec4<f32>((f32(((_e1295 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1295 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1295 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1295 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e1277 = (f32(_e1179) * 0.003921569f);
                                                let _e1279 = (f32(_e1208) * 0.003921569f);
                                                let _e1282 = (f32(_e1243) * 0.003921569f);
                                                let _e1284 = (f32(_e1272) * 0.003921569f);
                                                phi_5990_ = select(vec4<f32>(_e1282, _e1284, _e1282, _e1284), vec4<f32>(_e1277, _e1279, _e1277, _e1279), vec4(_e1143));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5990_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1318 = phi_5990_;
                                        phi_6093_ = _e1318;
                                        break;
                                    }
                                    default: {
                                        phi_6093_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1427 = phi_6093_;
                                let _e1430 = ((_e522.y & 1i) != 0i);
                                let _e1433 = ((_e522.x & 1i) != 0i);
                                let _e1441 = ((bitcast<u32>(_e522.y) * _e546) + bitcast<u32>(((_e522.x << u32(_e564)) >> u32(1i))));
                                let _e1443 = ((_e1441 / _e546) * _e546);
                                let _e1456 = (((select((_e545 + _e1441), (((_e545 + _e1443) + ((((_e1441 - _e1443) / 4u) ^ 1u) * 4u)) + (_e1441 & 3u)), _e1430) & _e560) | 0u) & 4095u);
                                let _e1463 = global_6.member[((_e548 + (_e1456 & 4294967292u)) >> u32(2u))];
                                let _e1469 = ((_e1463 >> u32((((_e1456 & 3u) * 8u) & 31u))) & 255u);
                                let _e1470 = (_e1441 + 1u);
                                let _e1472 = ((_e1470 / _e546) * _e546);
                                let _e1485 = (((select((_e545 + _e1470), (((_e545 + _e1472) + ((((_e1470 - _e1472) / 4u) ^ 1u) * 4u)) + (_e1470 & 3u)), _e1430) & _e560) | 0u) & 4095u);
                                let _e1492 = global_6.member[((_e548 + (_e1485 & 4294967292u)) >> u32(2u))];
                                let _e1498 = ((_e1492 >> u32((((_e1485 & 3u) * 8u) & 31u))) & 255u);
                                let _e1503 = ((_e1469 >> u32((select(4u, 0u, _e1433) & 31u))) & 15u);
                                let _e1505 = select((_e1441 + 2u), _e1441, _e557);
                                let _e1507 = ((_e1505 / _e546) * _e546);
                                let _e1520 = (((select((_e545 + _e1505), (((_e545 + _e1507) + ((((_e1505 - _e1507) / 4u) ^ 1u) * 4u)) + (_e1505 & 3u)), _e1430) & _e560) | _e635) & 4095u);
                                let _e1527 = global_6.member[((_e548 + (_e1520 & 4294967292u)) >> u32(2u))];
                                let _e1533 = ((_e1527 >> u32((((_e1520 & 3u) * 8u) & 31u))) & 255u);
                                let _e1534 = (_e1505 + 1u);
                                let _e1536 = ((_e1534 / _e546) * _e546);
                                let _e1549 = (((select((_e545 + _e1534), (((_e545 + _e1536) + ((((_e1534 - _e1536) / 4u) ^ 1u) * 4u)) + (_e1534 & 3u)), _e1430) & _e560) | _e635) & 4095u);
                                let _e1556 = global_6.member[((_e548 + (_e1549 & 4294967292u)) >> u32(2u))];
                                let _e1562 = ((_e1556 >> u32((((_e1549 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e543) {
                                    case 0: {
                                        switch i32(_e544) {
                                            case 2: {
                                                phi_6442_ = vec4((f32(((_e547 << u32(4u)) | _e1503)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1693 = (_e1503 & 14u);
                                                let _e1703 = (f32((((_e1693 << u32(4u)) | (_e1693 << u32(1u))) | (_e1693 >> u32(2u)))) * 0.003921569f);
                                                phi_6442_ = vec4<f32>(_e1703, _e1703, _e1703, select(0f, 1f, ((_e1503 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_6442_ = vec4((f32(((_e1503 << u32(4u)) | _e1503)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6442_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1715 = phi_6442_;
                                        phi_6443_ = _e1715;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e544) {
                                            case 3: {
                                                let _e1669 = ((_e1469 >> u32(4u)) & 15u);
                                                let _e1672 = ((_e1469 >> u32(0u)) & 15u);
                                                let _e1680 = (f32(((_e1669 << u32(4u)) | _e1669)) * 0.003921569f);
                                                phi_6412_ = vec4<f32>(_e1680, _e1680, _e1680, (f32(((_e1672 << u32(4u)) | _e1672)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_6412_ = vec4((f32(_e1469) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6412_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1685 = phi_6412_;
                                        phi_6443_ = _e1685;
                                        break;
                                    }
                                    case 2: {
                                        let _e1611 = (_e1498 | (_e1469 << u32(8u)));
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1629 = ((_e1611 >> u32(11u)) & 31u);
                                                let _e1632 = ((_e1611 >> u32(6u)) & 31u);
                                                let _e1635 = ((_e1611 >> u32(1u)) & 31u);
                                                phi_6388_ = vec4<f32>((f32(((_e1629 << u32(3u)) | (_e1629 >> u32(2u)))) * 0.003921569f), (f32(((_e1632 << u32(3u)) | (_e1632 >> u32(2u)))) * 0.003921569f), (f32(((_e1635 << u32(3u)) | (_e1635 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1611 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1623 = (f32(((_e1611 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_6388_ = vec4<f32>(_e1623, _e1623, _e1623, (f32((_e1611 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1614 = (f32(_e1469) * 0.003921569f);
                                                let _e1616 = (f32(_e1498) * 0.003921569f);
                                                phi_6388_ = vec4<f32>(_e1614, _e1616, _e1614, _e1616);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6388_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1662 = phi_6388_;
                                        phi_6443_ = _e1662;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e544) {
                                            case 0: {
                                                let _e1585 = ((((_e1469 << u32(24u)) | (_e1498 << u32(16u))) | (_e1533 << u32(8u))) | _e1562);
                                                phi_6340_ = vec4<f32>((f32(((_e1585 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1585 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1585 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1585 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e1567 = (f32(_e1469) * 0.003921569f);
                                                let _e1569 = (f32(_e1498) * 0.003921569f);
                                                let _e1572 = (f32(_e1533) * 0.003921569f);
                                                let _e1574 = (f32(_e1562) * 0.003921569f);
                                                phi_6340_ = select(vec4<f32>(_e1572, _e1574, _e1572, _e1574), vec4<f32>(_e1567, _e1569, _e1567, _e1569), vec4(_e1433));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6340_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1608 = phi_6340_;
                                        phi_6443_ = _e1608;
                                        break;
                                    }
                                    default: {
                                        phi_6443_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1717 = phi_6443_;
                                phi_3917_ = _e1717;
                                phi_3920_ = _e1427;
                                phi_3922_ = _e1137;
                                phi_6519_ = _e847;
                            } else {
                                let _e527 = textureLoad(global_4, vec3<i32>(_e291.x, _e291.y, 0i).xy, 0i);
                                let _e532 = textureLoad(global_4, vec3<i32>(_e368.x, _e368.y, 0i).xy, 0i);
                                let _e537 = textureLoad(global_4, vec3<i32>(_e445.x, _e445.y, 0i).xy, 0i);
                                let _e542 = textureLoad(global_4, vec3<i32>(_e522.x, _e522.y, 0i).xy, 0i);
                                phi_3917_ = _e542;
                                phi_3920_ = _e537;
                                phi_3922_ = _e532;
                                phi_6519_ = _e527;
                            }
                            let _e1719 = phi_3917_;
                            let _e1721 = phi_3920_;
                            let _e1723 = phi_3922_;
                            let _e1725 = phi_6519_;
                            let _e1727 = (_e193 - vec2<f32>(_e212));
                            let _e1745 = mix((mix(_e1725, _e1721, vec4(_e1727.x)) + ((_e1723 - _e1725) * _e1727.y)), (mix(_e1719, _e1723, vec4((1f - _e1727.x))) + ((_e1721 - _e1719) * (1f - _e1727.y))), vec4(step(1f, (_e1727.x + _e1727.y))));
                            let _e1746 = vec4((_e208 == 0u));
                            local_2 = select(_e1745, _e204, _e1746);
                            local_3 = select(_e206, _e1745, _e1746);
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1892 = local_2;
                            phi_3923_ = _e1892;
                            let _e1895 = local_3;
                            phi_3925_ = _e1895;
                            phi_3927_ = (_e208 + 1u);
                        }
                    }
                    if !(_e195) {
                        let _e1937 = local_4;
                        phi_6579_ = _e1937;
                    } else {
                        let _e1754 = local;
                        let _e1756 = local_1;
                        phi_6579_ = mix(_e1754, _e1756, vec4(fract(f32())));
                    }
                    let _e1759 = phi_6579_;
                    phi_6594_ = _e1759;
                    if ((_e172 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e1759.x, _e1759.y, _e1759.z, select(0f, 1f, ((i32((round((_e1759.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e1776 = phi_6594_;
                    phi_6595_ = _e1776;
                    break;
                }
            }
            let _e1778 = phi_6595_;
            let _e1782 = global.member[_e86].member;
            let _e1786 = global.member[_e86].member_3;
            let _e1788 = _e1782.xyz;
            let _e1789 = fma(_e1778.xyz, _e1788, vec3<f32>(0f, 0f, 0f));
            let _e1791 = fma(0f, 0f, _e1778.w);
            let _e1793 = fma(2.0078433f, step(_e1791, -0.50392157f), _e1791);
            let _e1795 = fma(-2.0078433f, step(1.5039216f, _e1793), _e1793);
            let _e1798 = fma(2.0078433f, step(_e1789.x, -1.0039216f), _e1789.x);
            let _e1803 = fma(2.0078433f, step(_e1789.y, -1.0039216f), _e1789.y);
            let _e1808 = fma(2.0078433f, step(_e1789.z, -1.0039216f), _e1789.z);
            let _e1812 = _e1786.xyz;
            let _e1815 = fma((_e1788 - _e1812), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e1798), _e1798), fma(-2.0078433f, step(1.0039216f, _e1803), _e1803), fma(-2.0078433f, step(1.0039216f, _e1808), _e1808), _e1795).xyz, _e1812);
            let _e1816 = fma(0f, 0f, _e1795);
            let _e1819 = fma(2.0078433f, step(_e1815.x, -0.50392157f), _e1815.x);
            let _e1825 = fma(2.0078433f, step(_e1815.y, -0.50392157f), _e1815.y);
            let _e1831 = fma(2.0078433f, step(_e1815.z, -0.50392157f), _e1815.z);
            let _e1836 = fma(2.0078433f, step(_e1816, -0.50392157f), _e1816);
            let _e1839 = clamp(fma(-2.0078433f, step(1.5039216f, _e1836), _e1836), 0f, 1f);
            let _e1840 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e1819), _e1819), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e1825), _e1825), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e1831), _e1831), 0f, 1f), _e1839);
            let _e1850 = vec4<f32>(_e1840.x, _e1840.y, _e1840.z, 0.03137255f);
            let _e1854 = global_3.member[_e78].member_4;
            phi_11528_ = _e1850;
            if (_e1854 > 0u) {
                let _e1875 = (f32(((_e1854 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e1850, vec4<f32>((f32(((_e1854 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1854 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1854 >> u32(8u)) & 255u)) * 0.003921569f), _e1875), vec4(_e1875));
            }
            let _e1880 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e1839);
            phi_11530_ = _e1880;
            phi_11531_ = true;
            break;
        }
    }
    let _e1882 = phi_11529_;
    let _e1884 = phi_11530_;
    let _e1886 = phi_11531_;
    if !(_e1886) {
        discard;
    }
    global_11 = _e1884;
    global_12 = _e1882;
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
