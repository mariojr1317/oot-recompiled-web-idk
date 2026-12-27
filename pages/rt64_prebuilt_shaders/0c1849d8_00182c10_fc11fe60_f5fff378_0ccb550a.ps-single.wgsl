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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e73 = global_7;
    let _e74 = global_8;
    let _e75 = global_10;
    switch i32(0u) {
        default: {
            let _e78 = dpdx(_e74);
            let _e79 = dpdy(_e74);
            let _e83 = global_3.member[_e75].member;
            if (_e73.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e88 = global_3.member[_e75].member_2;
            let _e92 = global_1.member[_e88].member;
            let _e96 = global_1.member[_e88].member_1;
            let _e100 = global_1.member[_e88].member_2;
            let _e104 = global_1.member[_e88].member_3;
            let _e108 = global_1.member[_e88].member_4;
            let _e112 = global_1.member[_e88].member_5;
            let _e116 = global_1.member[_e88].member_6;
            let _e120 = global_1.member[_e88].member_7;
            let _e124 = global_1.member[_e88].member_8;
            let _e128 = global_1.member[_e88].member_9;
            let _e132 = global_1.member[_e88].member_10;
            let _e136 = global_1.member[_e88].member_11;
            let _e140 = global_1.member[_e88].member_12;
            let _e141 = global_3.member[_e75].member_2;
            let _e145 = global_2.member[_e141].member;
            let _e149 = global_2.member[_e141].member_1;
            let _e153 = global_2.member[_e141].member_2;
            let _e157 = global_2.member[_e141].member_3;
            let _e161 = global_2.member[_e141].member_4;
            let _e165 = global_2.member[_e141].member_5;
            let _e169 = global_2.member[_e141].member_6;
            switch i32(0u) {
                default: {
                    let _e175 = ((_e74 * 1f) * vec2<f32>(_e120, _e124));
                    phi_3800_ = _e175;
                    if !(((_e169 & 2u) != 0u)) {
                        phi_3800_ = (round((_e175 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e181 = phi_3800_;
                    phi_3806_ = _e181;
                    if ((_e169 & 32u) != 0u) {
                        phi_3806_ = (_e181 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e186 = phi_3806_;
                    let _e190 = fma(_e186, _e149, ((vec2<f32>(_e128, _e132) * _e145) * vec2<f32>(-0.25f, -0.25f)));
                    let _e192 = ((_e169 & 16u) != 0u);
                    if _e192 {
                        let _e193 = _e161.xy;
                        let _e195 = (_e193 / _e149);
                        let _e198 = textureSampleGrad(global_4, global_5, (_e190 / _e193), (_e78 / _e195), (_e79 / _e195));
                        phi_6595_ = _e198;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e201 = phi_3923_;
                        let _e203 = phi_3925_;
                        let _e205 = phi_3927_;
                        local = _e203;
                        local_1 = _e201;
                        local_4 = _e203;
                        if (_e205 < select(1u, 2u, _e192)) {
                            let _e209 = vec2<i32>(floor(_e190));
                            let _e211 = ((_e169 & 8u) != 0u);
                            let _e212 = !(_e211);
                            if _e212 {
                                let _e277 = vec2<i32>(_e161.xy);
                                phi_4181_ = vec2<i32>(clamp(_e209.x, 0i, (_e277.x - 1i)), clamp(_e209.y, 0i, (_e277.y - 1i)));
                            } else {
                                let _e226 = i32(clamp(f32(_e209.x), 0f, (fma(round((_e149.x * _e136)), 0.25f, (round((_e149.x * _e128)) * -0.25f)) + round((_e149.x - 1f)))));
                                let _e240 = i32(clamp(f32(_e209.y), 0f, (fma(round((_e149.y * _e140)), 0.25f, (round((_e149.y * _e132)) * -0.25f)) + round((_e149.y - 1f)))));
                                let _e244 = i32(round((f32(_e112) * _e149.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e244 != 0i) {
                                            phi_4046_ = (_e226 - (_e244 * i32(floor((f32(_e226) / f32(_e244))))));
                                            break;
                                        } else {
                                            phi_4046_ = _e226;
                                            break;
                                        }
                                    }
                                }
                                let _e255 = phi_4046_;
                                let _e259 = i32(round((f32(_e116) * _e149.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e259 != 0i) {
                                            phi_4115_ = (_e240 - (_e259 * i32(floor((f32(_e240) / f32(_e259))))));
                                            break;
                                        } else {
                                            phi_4115_ = _e240;
                                            break;
                                        }
                                    }
                                }
                                let _e270 = phi_4115_;
                                phi_4181_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e255, _e270)) & _e157) + _e153));
                            }
                            let _e288 = phi_4181_;
                            let _e289 = (_e209 + vec2<i32>(0i, 1i));
                            if _e212 {
                                let _e354 = vec2<i32>(_e161.xy);
                                phi_4409_ = vec2<i32>(clamp(_e289.x, 0i, (_e354.x - 1i)), clamp(_e289.y, 0i, (_e354.y - 1i)));
                            } else {
                                let _e303 = i32(clamp(f32(_e289.x), 0f, (fma(round((_e149.x * _e136)), 0.25f, (round((_e149.x * _e128)) * -0.25f)) + round((_e149.x - 1f)))));
                                let _e317 = i32(clamp(f32(_e289.y), 0f, (fma(round((_e149.y * _e140)), 0.25f, (round((_e149.y * _e132)) * -0.25f)) + round((_e149.y - 1f)))));
                                let _e321 = i32(round((f32(_e112) * _e149.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e321 != 0i) {
                                            phi_4274_ = (_e303 - (_e321 * i32(floor((f32(_e303) / f32(_e321))))));
                                            break;
                                        } else {
                                            phi_4274_ = _e303;
                                            break;
                                        }
                                    }
                                }
                                let _e332 = phi_4274_;
                                let _e336 = i32(round((f32(_e116) * _e149.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e336 != 0i) {
                                            phi_4343_ = (_e317 - (_e336 * i32(floor((f32(_e317) / f32(_e336))))));
                                            break;
                                        } else {
                                            phi_4343_ = _e317;
                                            break;
                                        }
                                    }
                                }
                                let _e347 = phi_4343_;
                                phi_4409_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e332, _e347)) & _e157) + _e153));
                            }
                            let _e365 = phi_4409_;
                            let _e366 = (_e209 + vec2<i32>(1i, 0i));
                            if _e212 {
                                let _e431 = vec2<i32>(_e161.xy);
                                phi_4637_ = vec2<i32>(clamp(_e366.x, 0i, (_e431.x - 1i)), clamp(_e366.y, 0i, (_e431.y - 1i)));
                            } else {
                                let _e380 = i32(clamp(f32(_e366.x), 0f, (fma(round((_e149.x * _e136)), 0.25f, (round((_e149.x * _e128)) * -0.25f)) + round((_e149.x - 1f)))));
                                let _e394 = i32(clamp(f32(_e366.y), 0f, (fma(round((_e149.y * _e140)), 0.25f, (round((_e149.y * _e132)) * -0.25f)) + round((_e149.y - 1f)))));
                                let _e398 = i32(round((f32(_e112) * _e149.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e398 != 0i) {
                                            phi_4502_ = (_e380 - (_e398 * i32(floor((f32(_e380) / f32(_e398))))));
                                            break;
                                        } else {
                                            phi_4502_ = _e380;
                                            break;
                                        }
                                    }
                                }
                                let _e409 = phi_4502_;
                                let _e413 = i32(round((f32(_e116) * _e149.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e413 != 0i) {
                                            phi_4571_ = (_e394 - (_e413 * i32(floor((f32(_e394) / f32(_e413))))));
                                            break;
                                        } else {
                                            phi_4571_ = _e394;
                                            break;
                                        }
                                    }
                                }
                                let _e424 = phi_4571_;
                                phi_4637_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e409, _e424)) & _e157) + _e153));
                            }
                            let _e442 = phi_4637_;
                            let _e443 = (_e209 + vec2<i32>(1i, 1i));
                            if _e212 {
                                let _e508 = vec2<i32>(_e161.xy);
                                phi_4865_ = vec2<i32>(clamp(_e443.x, 0i, (_e508.x - 1i)), clamp(_e443.y, 0i, (_e508.y - 1i)));
                            } else {
                                let _e457 = i32(clamp(f32(_e443.x), 0f, (fma(round((_e149.x * _e136)), 0.25f, (round((_e149.x * _e128)) * -0.25f)) + round((_e149.x - 1f)))));
                                let _e471 = i32(clamp(f32(_e443.y), 0f, (fma(round((_e149.y * _e140)), 0.25f, (round((_e149.y * _e132)) * -0.25f)) + round((_e149.y - 1f)))));
                                let _e475 = i32(round((f32(_e112) * _e149.x)));
                                switch i32(0u) {
                                    default: {
                                        if (_e475 != 0i) {
                                            phi_4730_ = (_e457 - (_e475 * i32(floor((f32(_e457) / f32(_e475))))));
                                            break;
                                        } else {
                                            phi_4730_ = _e457;
                                            break;
                                        }
                                    }
                                }
                                let _e486 = phi_4730_;
                                let _e490 = i32(round((f32(_e116) * _e149.y)));
                                switch i32(0u) {
                                    default: {
                                        if (_e490 != 0i) {
                                            phi_4799_ = (_e471 - (_e490 * i32(floor((f32(_e471) / f32(_e490))))));
                                            break;
                                        } else {
                                            phi_4799_ = _e471;
                                            break;
                                        }
                                    }
                                }
                                let _e501 = phi_4799_;
                                phi_4865_ = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e486, _e501)) & _e157) + _e153));
                            }
                            let _e519 = phi_4865_;
                            if _e211 {
                                let _e540 = bitcast<u32>(_e96);
                                let _e541 = bitcast<u32>(_e92);
                                let _e542 = bitcast<u32>(_e104);
                                let _e543 = bitcast<u32>(_e100);
                                let _e544 = bitcast<u32>(_e108);
                                let _e545 = (_e165 * 4096u);
                                let _e548 = ((_e288.y & 1i) != 0i);
                                let _e551 = ((_e288.x & 1i) != 0i);
                                let _e554 = ((_e541 == 0u) && (_e540 == 3u));
                                let _e557 = select(4095u, 2047u, (_e554 || false));
                                let _e561 = (bitcast<i32>(select(_e540, 2u, _e554)) & 31i);
                                let _e567 = ((bitcast<u32>(_e288.y) * _e543) + bitcast<u32>(((_e288.x << u32(_e561)) >> u32(1i))));
                                let _e569 = ((_e567 / _e543) * _e543);
                                let _e582 = (((select((_e542 + _e567), (((_e542 + _e569) + ((((_e567 - _e569) / 4u) ^ 1u) * 4u)) + (_e567 & 3u)), _e548) & _e557) | 0u) & 4095u);
                                let _e589 = global_6.member[((_e545 + (_e582 & 4294967292u)) >> u32(2u))];
                                let _e595 = ((_e589 >> u32((((_e582 & 3u) * 8u) & 31u))) & 255u);
                                let _e596 = (_e567 + 1u);
                                let _e598 = ((_e596 / _e543) * _e543);
                                let _e611 = (((select((_e542 + _e596), (((_e542 + _e598) + ((((_e596 - _e598) / 4u) ^ 1u) * 4u)) + (_e596 & 3u)), _e548) & _e557) | 0u) & 4095u);
                                let _e618 = global_6.member[((_e545 + (_e611 & 4294967292u)) >> u32(2u))];
                                let _e624 = ((_e618 >> u32((((_e611 & 3u) * 8u) & 31u))) & 255u);
                                let _e629 = ((_e595 >> u32((select(4u, 0u, _e551) & 31u))) & 15u);
                                let _e631 = select((_e567 + 2u), _e567, _e554);
                                let _e632 = select(0u, 2048u, _e554);
                                let _e634 = ((_e631 / _e543) * _e543);
                                let _e647 = (((select((_e542 + _e631), (((_e542 + _e634) + ((((_e631 - _e634) / 4u) ^ 1u) * 4u)) + (_e631 & 3u)), _e548) & _e557) | _e632) & 4095u);
                                let _e654 = global_6.member[((_e545 + (_e647 & 4294967292u)) >> u32(2u))];
                                let _e660 = ((_e654 >> u32((((_e647 & 3u) * 8u) & 31u))) & 255u);
                                let _e661 = (_e631 + 1u);
                                let _e663 = ((_e661 / _e543) * _e543);
                                let _e676 = (((select((_e542 + _e661), (((_e542 + _e663) + ((((_e661 - _e663) / 4u) ^ 1u) * 4u)) + (_e661 & 3u)), _e548) & _e557) | _e632) & 4095u);
                                let _e683 = global_6.member[((_e545 + (_e676 & 4294967292u)) >> u32(2u))];
                                let _e689 = ((_e683 >> u32((((_e676 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e540) {
                                    case 0: {
                                        switch i32(_e541) {
                                            case 2: {
                                                phi_5390_ = vec4((f32(((_e544 << u32(4u)) | _e629)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e820 = (_e629 & 14u);
                                                let _e830 = (f32((((_e820 << u32(4u)) | (_e820 << u32(1u))) | (_e820 >> u32(2u)))) * 0.003921569f);
                                                phi_5390_ = vec4<f32>(_e830, _e830, _e830, select(0f, 1f, ((_e629 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_5390_ = vec4((f32(((_e629 << u32(4u)) | _e629)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5390_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e842 = phi_5390_;
                                        phi_5391_ = _e842;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e541) {
                                            case 3: {
                                                let _e796 = ((_e595 >> u32(4u)) & 15u);
                                                let _e799 = ((_e595 >> u32(0u)) & 15u);
                                                let _e807 = (f32(((_e796 << u32(4u)) | _e796)) * 0.003921569f);
                                                phi_5360_ = vec4<f32>(_e807, _e807, _e807, (f32(((_e799 << u32(4u)) | _e799)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_5360_ = vec4((f32(_e595) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5360_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e812 = phi_5360_;
                                        phi_5391_ = _e812;
                                        break;
                                    }
                                    case 2: {
                                        let _e738 = (_e624 | (_e595 << u32(8u)));
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e756 = ((_e738 >> u32(11u)) & 31u);
                                                let _e759 = ((_e738 >> u32(6u)) & 31u);
                                                let _e762 = ((_e738 >> u32(1u)) & 31u);
                                                phi_5336_ = vec4<f32>((f32(((_e756 << u32(3u)) | (_e756 >> u32(2u)))) * 0.003921569f), (f32(((_e759 << u32(3u)) | (_e759 >> u32(2u)))) * 0.003921569f), (f32(((_e762 << u32(3u)) | (_e762 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e738 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e750 = (f32(((_e738 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_5336_ = vec4<f32>(_e750, _e750, _e750, (f32((_e738 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e741 = (f32(_e595) * 0.003921569f);
                                                let _e743 = (f32(_e624) * 0.003921569f);
                                                phi_5336_ = vec4<f32>(_e741, _e743, _e741, _e743);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5336_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e789 = phi_5336_;
                                        phi_5391_ = _e789;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e712 = ((((_e595 << u32(24u)) | (_e624 << u32(16u))) | (_e660 << u32(8u))) | _e689);
                                                phi_5288_ = vec4<f32>((f32(((_e712 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e712 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e712 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e712 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e694 = (f32(_e595) * 0.003921569f);
                                                let _e696 = (f32(_e624) * 0.003921569f);
                                                let _e699 = (f32(_e660) * 0.003921569f);
                                                let _e701 = (f32(_e689) * 0.003921569f);
                                                phi_5288_ = select(vec4<f32>(_e699, _e701, _e699, _e701), vec4<f32>(_e694, _e696, _e694, _e696), vec4(_e551));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5288_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e735 = phi_5288_;
                                        phi_5391_ = _e735;
                                        break;
                                    }
                                    default: {
                                        phi_5391_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e844 = phi_5391_;
                                let _e847 = ((_e365.y & 1i) != 0i);
                                let _e850 = ((_e365.x & 1i) != 0i);
                                let _e858 = ((bitcast<u32>(_e365.y) * _e543) + bitcast<u32>(((_e365.x << u32(_e561)) >> u32(1i))));
                                let _e860 = ((_e858 / _e543) * _e543);
                                let _e873 = (((select((_e542 + _e858), (((_e542 + _e860) + ((((_e858 - _e860) / 4u) ^ 1u) * 4u)) + (_e858 & 3u)), _e847) & _e557) | 0u) & 4095u);
                                let _e880 = global_6.member[((_e545 + (_e873 & 4294967292u)) >> u32(2u))];
                                let _e886 = ((_e880 >> u32((((_e873 & 3u) * 8u) & 31u))) & 255u);
                                let _e887 = (_e858 + 1u);
                                let _e889 = ((_e887 / _e543) * _e543);
                                let _e902 = (((select((_e542 + _e887), (((_e542 + _e889) + ((((_e887 - _e889) / 4u) ^ 1u) * 4u)) + (_e887 & 3u)), _e847) & _e557) | 0u) & 4095u);
                                let _e909 = global_6.member[((_e545 + (_e902 & 4294967292u)) >> u32(2u))];
                                let _e915 = ((_e909 >> u32((((_e902 & 3u) * 8u) & 31u))) & 255u);
                                let _e920 = ((_e886 >> u32((select(4u, 0u, _e850) & 31u))) & 15u);
                                let _e922 = select((_e858 + 2u), _e858, _e554);
                                let _e924 = ((_e922 / _e543) * _e543);
                                let _e937 = (((select((_e542 + _e922), (((_e542 + _e924) + ((((_e922 - _e924) / 4u) ^ 1u) * 4u)) + (_e922 & 3u)), _e847) & _e557) | _e632) & 4095u);
                                let _e944 = global_6.member[((_e545 + (_e937 & 4294967292u)) >> u32(2u))];
                                let _e950 = ((_e944 >> u32((((_e937 & 3u) * 8u) & 31u))) & 255u);
                                let _e951 = (_e922 + 1u);
                                let _e953 = ((_e951 / _e543) * _e543);
                                let _e966 = (((select((_e542 + _e951), (((_e542 + _e953) + ((((_e951 - _e953) / 4u) ^ 1u) * 4u)) + (_e951 & 3u)), _e847) & _e557) | _e632) & 4095u);
                                let _e973 = global_6.member[((_e545 + (_e966 & 4294967292u)) >> u32(2u))];
                                let _e979 = ((_e973 >> u32((((_e966 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e540) {
                                    case 0: {
                                        switch i32(_e541) {
                                            case 2: {
                                                phi_5742_ = vec4((f32(((_e544 << u32(4u)) | _e920)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1110 = (_e920 & 14u);
                                                let _e1120 = (f32((((_e1110 << u32(4u)) | (_e1110 << u32(1u))) | (_e1110 >> u32(2u)))) * 0.003921569f);
                                                phi_5742_ = vec4<f32>(_e1120, _e1120, _e1120, select(0f, 1f, ((_e920 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_5742_ = vec4((f32(((_e920 << u32(4u)) | _e920)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5742_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1132 = phi_5742_;
                                        phi_5743_ = _e1132;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e541) {
                                            case 3: {
                                                let _e1086 = ((_e886 >> u32(4u)) & 15u);
                                                let _e1089 = ((_e886 >> u32(0u)) & 15u);
                                                let _e1097 = (f32(((_e1086 << u32(4u)) | _e1086)) * 0.003921569f);
                                                phi_5712_ = vec4<f32>(_e1097, _e1097, _e1097, (f32(((_e1089 << u32(4u)) | _e1089)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_5712_ = vec4((f32(_e886) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5712_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1102 = phi_5712_;
                                        phi_5743_ = _e1102;
                                        break;
                                    }
                                    case 2: {
                                        let _e1028 = (_e915 | (_e886 << u32(8u)));
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1046 = ((_e1028 >> u32(11u)) & 31u);
                                                let _e1049 = ((_e1028 >> u32(6u)) & 31u);
                                                let _e1052 = ((_e1028 >> u32(1u)) & 31u);
                                                phi_5688_ = vec4<f32>((f32(((_e1046 << u32(3u)) | (_e1046 >> u32(2u)))) * 0.003921569f), (f32(((_e1049 << u32(3u)) | (_e1049 >> u32(2u)))) * 0.003921569f), (f32(((_e1052 << u32(3u)) | (_e1052 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1028 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1040 = (f32(((_e1028 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_5688_ = vec4<f32>(_e1040, _e1040, _e1040, (f32((_e1028 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1031 = (f32(_e886) * 0.003921569f);
                                                let _e1033 = (f32(_e915) * 0.003921569f);
                                                phi_5688_ = vec4<f32>(_e1031, _e1033, _e1031, _e1033);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5688_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1079 = phi_5688_;
                                        phi_5743_ = _e1079;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1002 = ((((_e886 << u32(24u)) | (_e915 << u32(16u))) | (_e950 << u32(8u))) | _e979);
                                                phi_5640_ = vec4<f32>((f32(((_e1002 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1002 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1002 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1002 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e984 = (f32(_e886) * 0.003921569f);
                                                let _e986 = (f32(_e915) * 0.003921569f);
                                                let _e989 = (f32(_e950) * 0.003921569f);
                                                let _e991 = (f32(_e979) * 0.003921569f);
                                                phi_5640_ = select(vec4<f32>(_e989, _e991, _e989, _e991), vec4<f32>(_e984, _e986, _e984, _e986), vec4(_e850));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5640_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1025 = phi_5640_;
                                        phi_5743_ = _e1025;
                                        break;
                                    }
                                    default: {
                                        phi_5743_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1134 = phi_5743_;
                                let _e1137 = ((_e442.y & 1i) != 0i);
                                let _e1140 = ((_e442.x & 1i) != 0i);
                                let _e1148 = ((bitcast<u32>(_e442.y) * _e543) + bitcast<u32>(((_e442.x << u32(_e561)) >> u32(1i))));
                                let _e1150 = ((_e1148 / _e543) * _e543);
                                let _e1163 = (((select((_e542 + _e1148), (((_e542 + _e1150) + ((((_e1148 - _e1150) / 4u) ^ 1u) * 4u)) + (_e1148 & 3u)), _e1137) & _e557) | 0u) & 4095u);
                                let _e1170 = global_6.member[((_e545 + (_e1163 & 4294967292u)) >> u32(2u))];
                                let _e1176 = ((_e1170 >> u32((((_e1163 & 3u) * 8u) & 31u))) & 255u);
                                let _e1177 = (_e1148 + 1u);
                                let _e1179 = ((_e1177 / _e543) * _e543);
                                let _e1192 = (((select((_e542 + _e1177), (((_e542 + _e1179) + ((((_e1177 - _e1179) / 4u) ^ 1u) * 4u)) + (_e1177 & 3u)), _e1137) & _e557) | 0u) & 4095u);
                                let _e1199 = global_6.member[((_e545 + (_e1192 & 4294967292u)) >> u32(2u))];
                                let _e1205 = ((_e1199 >> u32((((_e1192 & 3u) * 8u) & 31u))) & 255u);
                                let _e1210 = ((_e1176 >> u32((select(4u, 0u, _e1140) & 31u))) & 15u);
                                let _e1212 = select((_e1148 + 2u), _e1148, _e554);
                                let _e1214 = ((_e1212 / _e543) * _e543);
                                let _e1227 = (((select((_e542 + _e1212), (((_e542 + _e1214) + ((((_e1212 - _e1214) / 4u) ^ 1u) * 4u)) + (_e1212 & 3u)), _e1137) & _e557) | _e632) & 4095u);
                                let _e1234 = global_6.member[((_e545 + (_e1227 & 4294967292u)) >> u32(2u))];
                                let _e1240 = ((_e1234 >> u32((((_e1227 & 3u) * 8u) & 31u))) & 255u);
                                let _e1241 = (_e1212 + 1u);
                                let _e1243 = ((_e1241 / _e543) * _e543);
                                let _e1256 = (((select((_e542 + _e1241), (((_e542 + _e1243) + ((((_e1241 - _e1243) / 4u) ^ 1u) * 4u)) + (_e1241 & 3u)), _e1137) & _e557) | _e632) & 4095u);
                                let _e1263 = global_6.member[((_e545 + (_e1256 & 4294967292u)) >> u32(2u))];
                                let _e1269 = ((_e1263 >> u32((((_e1256 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e540) {
                                    case 0: {
                                        switch i32(_e541) {
                                            case 2: {
                                                phi_6092_ = vec4((f32(((_e544 << u32(4u)) | _e1210)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1400 = (_e1210 & 14u);
                                                let _e1410 = (f32((((_e1400 << u32(4u)) | (_e1400 << u32(1u))) | (_e1400 >> u32(2u)))) * 0.003921569f);
                                                phi_6092_ = vec4<f32>(_e1410, _e1410, _e1410, select(0f, 1f, ((_e1210 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_6092_ = vec4((f32(((_e1210 << u32(4u)) | _e1210)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6092_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1422 = phi_6092_;
                                        phi_6093_ = _e1422;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e541) {
                                            case 3: {
                                                let _e1376 = ((_e1176 >> u32(4u)) & 15u);
                                                let _e1379 = ((_e1176 >> u32(0u)) & 15u);
                                                let _e1387 = (f32(((_e1376 << u32(4u)) | _e1376)) * 0.003921569f);
                                                phi_6062_ = vec4<f32>(_e1387, _e1387, _e1387, (f32(((_e1379 << u32(4u)) | _e1379)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_6062_ = vec4((f32(_e1176) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6062_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1392 = phi_6062_;
                                        phi_6093_ = _e1392;
                                        break;
                                    }
                                    case 2: {
                                        let _e1318 = (_e1205 | (_e1176 << u32(8u)));
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1336 = ((_e1318 >> u32(11u)) & 31u);
                                                let _e1339 = ((_e1318 >> u32(6u)) & 31u);
                                                let _e1342 = ((_e1318 >> u32(1u)) & 31u);
                                                phi_6038_ = vec4<f32>((f32(((_e1336 << u32(3u)) | (_e1336 >> u32(2u)))) * 0.003921569f), (f32(((_e1339 << u32(3u)) | (_e1339 >> u32(2u)))) * 0.003921569f), (f32(((_e1342 << u32(3u)) | (_e1342 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1318 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1330 = (f32(((_e1318 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_6038_ = vec4<f32>(_e1330, _e1330, _e1330, (f32((_e1318 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1321 = (f32(_e1176) * 0.003921569f);
                                                let _e1323 = (f32(_e1205) * 0.003921569f);
                                                phi_6038_ = vec4<f32>(_e1321, _e1323, _e1321, _e1323);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6038_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1369 = phi_6038_;
                                        phi_6093_ = _e1369;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1292 = ((((_e1176 << u32(24u)) | (_e1205 << u32(16u))) | (_e1240 << u32(8u))) | _e1269);
                                                phi_5990_ = vec4<f32>((f32(((_e1292 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1292 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1292 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1292 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e1274 = (f32(_e1176) * 0.003921569f);
                                                let _e1276 = (f32(_e1205) * 0.003921569f);
                                                let _e1279 = (f32(_e1240) * 0.003921569f);
                                                let _e1281 = (f32(_e1269) * 0.003921569f);
                                                phi_5990_ = select(vec4<f32>(_e1279, _e1281, _e1279, _e1281), vec4<f32>(_e1274, _e1276, _e1274, _e1276), vec4(_e1140));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_5990_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1315 = phi_5990_;
                                        phi_6093_ = _e1315;
                                        break;
                                    }
                                    default: {
                                        phi_6093_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1424 = phi_6093_;
                                let _e1427 = ((_e519.y & 1i) != 0i);
                                let _e1430 = ((_e519.x & 1i) != 0i);
                                let _e1438 = ((bitcast<u32>(_e519.y) * _e543) + bitcast<u32>(((_e519.x << u32(_e561)) >> u32(1i))));
                                let _e1440 = ((_e1438 / _e543) * _e543);
                                let _e1453 = (((select((_e542 + _e1438), (((_e542 + _e1440) + ((((_e1438 - _e1440) / 4u) ^ 1u) * 4u)) + (_e1438 & 3u)), _e1427) & _e557) | 0u) & 4095u);
                                let _e1460 = global_6.member[((_e545 + (_e1453 & 4294967292u)) >> u32(2u))];
                                let _e1466 = ((_e1460 >> u32((((_e1453 & 3u) * 8u) & 31u))) & 255u);
                                let _e1467 = (_e1438 + 1u);
                                let _e1469 = ((_e1467 / _e543) * _e543);
                                let _e1482 = (((select((_e542 + _e1467), (((_e542 + _e1469) + ((((_e1467 - _e1469) / 4u) ^ 1u) * 4u)) + (_e1467 & 3u)), _e1427) & _e557) | 0u) & 4095u);
                                let _e1489 = global_6.member[((_e545 + (_e1482 & 4294967292u)) >> u32(2u))];
                                let _e1495 = ((_e1489 >> u32((((_e1482 & 3u) * 8u) & 31u))) & 255u);
                                let _e1500 = ((_e1466 >> u32((select(4u, 0u, _e1430) & 31u))) & 15u);
                                let _e1502 = select((_e1438 + 2u), _e1438, _e554);
                                let _e1504 = ((_e1502 / _e543) * _e543);
                                let _e1517 = (((select((_e542 + _e1502), (((_e542 + _e1504) + ((((_e1502 - _e1504) / 4u) ^ 1u) * 4u)) + (_e1502 & 3u)), _e1427) & _e557) | _e632) & 4095u);
                                let _e1524 = global_6.member[((_e545 + (_e1517 & 4294967292u)) >> u32(2u))];
                                let _e1530 = ((_e1524 >> u32((((_e1517 & 3u) * 8u) & 31u))) & 255u);
                                let _e1531 = (_e1502 + 1u);
                                let _e1533 = ((_e1531 / _e543) * _e543);
                                let _e1546 = (((select((_e542 + _e1531), (((_e542 + _e1533) + ((((_e1531 - _e1533) / 4u) ^ 1u) * 4u)) + (_e1531 & 3u)), _e1427) & _e557) | _e632) & 4095u);
                                let _e1553 = global_6.member[((_e545 + (_e1546 & 4294967292u)) >> u32(2u))];
                                let _e1559 = ((_e1553 >> u32((((_e1546 & 3u) * 8u) & 31u))) & 255u);
                                switch i32(_e540) {
                                    case 0: {
                                        switch i32(_e541) {
                                            case 2: {
                                                phi_6442_ = vec4((f32(((_e544 << u32(4u)) | _e1500)) * 0.003921569f));
                                                break;
                                            }
                                            case 3: {
                                                let _e1690 = (_e1500 & 14u);
                                                let _e1700 = (f32((((_e1690 << u32(4u)) | (_e1690 << u32(1u))) | (_e1690 >> u32(2u)))) * 0.003921569f);
                                                phi_6442_ = vec4<f32>(_e1700, _e1700, _e1700, select(0f, 1f, ((_e1500 & 1u) != 0u)));
                                                break;
                                            }
                                            case 4, 0: {
                                                phi_6442_ = vec4((f32(((_e1500 << u32(4u)) | _e1500)) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6442_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1712 = phi_6442_;
                                        phi_6443_ = _e1712;
                                        break;
                                    }
                                    case 1: {
                                        switch i32(_e541) {
                                            case 3: {
                                                let _e1666 = ((_e1466 >> u32(4u)) & 15u);
                                                let _e1669 = ((_e1466 >> u32(0u)) & 15u);
                                                let _e1677 = (f32(((_e1666 << u32(4u)) | _e1666)) * 0.003921569f);
                                                phi_6412_ = vec4<f32>(_e1677, _e1677, _e1677, (f32(((_e1669 << u32(4u)) | _e1669)) * 0.003921569f));
                                                break;
                                            }
                                            case 4, 0, 2: {
                                                phi_6412_ = vec4((f32(_e1466) * 0.003921569f));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6412_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1682 = phi_6412_;
                                        phi_6443_ = _e1682;
                                        break;
                                    }
                                    case 2: {
                                        let _e1608 = (_e1495 | (_e1466 << u32(8u)));
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1626 = ((_e1608 >> u32(11u)) & 31u);
                                                let _e1629 = ((_e1608 >> u32(6u)) & 31u);
                                                let _e1632 = ((_e1608 >> u32(1u)) & 31u);
                                                phi_6388_ = vec4<f32>((f32(((_e1626 << u32(3u)) | (_e1626 >> u32(2u)))) * 0.003921569f), (f32(((_e1629 << u32(3u)) | (_e1629 >> u32(2u)))) * 0.003921569f), (f32(((_e1632 << u32(3u)) | (_e1632 >> u32(2u)))) * 0.003921569f), select(0f, 1f, ((_e1608 & 1u) != 0u)));
                                                break;
                                            }
                                            case 3: {
                                                let _e1620 = (f32(((_e1608 >> u32(8u)) & 255u)) * 0.003921569f);
                                                phi_6388_ = vec4<f32>(_e1620, _e1620, _e1620, (f32((_e1608 & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 4: {
                                                let _e1611 = (f32(_e1466) * 0.003921569f);
                                                let _e1613 = (f32(_e1495) * 0.003921569f);
                                                phi_6388_ = vec4<f32>(_e1611, _e1613, _e1611, _e1613);
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6388_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1659 = phi_6388_;
                                        phi_6443_ = _e1659;
                                        break;
                                    }
                                    case 3: {
                                        switch i32(_e541) {
                                            case 0: {
                                                let _e1582 = ((((_e1466 << u32(24u)) | (_e1495 << u32(16u))) | (_e1530 << u32(8u))) | _e1559);
                                                phi_6340_ = vec4<f32>((f32(((_e1582 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1582 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1582 >> u32(8u)) & 255u)) * 0.003921569f), (f32(((_e1582 >> u32(0u)) & 255u)) * 0.003921569f));
                                                break;
                                            }
                                            case 2, 3, 4: {
                                                let _e1564 = (f32(_e1466) * 0.003921569f);
                                                let _e1566 = (f32(_e1495) * 0.003921569f);
                                                let _e1569 = (f32(_e1530) * 0.003921569f);
                                                let _e1571 = (f32(_e1559) * 0.003921569f);
                                                phi_6340_ = select(vec4<f32>(_e1569, _e1571, _e1569, _e1571), vec4<f32>(_e1564, _e1566, _e1564, _e1566), vec4(_e1430));
                                                break;
                                            }
                                            case 1, default: {
                                                phi_6340_ = vec4<f32>(0f, 0f, 0f, 1f);
                                                break;
                                            }
                                        }
                                        let _e1605 = phi_6340_;
                                        phi_6443_ = _e1605;
                                        break;
                                    }
                                    default: {
                                        phi_6443_ = vec4<f32>(0f, 0f, 0f, 1f);
                                        break;
                                    }
                                }
                                let _e1714 = phi_6443_;
                                phi_3917_ = _e1714;
                                phi_3920_ = _e1424;
                                phi_3922_ = _e1134;
                                phi_6519_ = _e844;
                            } else {
                                let _e524 = textureLoad(global_4, vec3<i32>(_e288.x, _e288.y, 0i).xy, 0i);
                                let _e529 = textureLoad(global_4, vec3<i32>(_e365.x, _e365.y, 0i).xy, 0i);
                                let _e534 = textureLoad(global_4, vec3<i32>(_e442.x, _e442.y, 0i).xy, 0i);
                                let _e539 = textureLoad(global_4, vec3<i32>(_e519.x, _e519.y, 0i).xy, 0i);
                                phi_3917_ = _e539;
                                phi_3920_ = _e534;
                                phi_3922_ = _e529;
                                phi_6519_ = _e524;
                            }
                            let _e1716 = phi_3917_;
                            let _e1718 = phi_3920_;
                            let _e1720 = phi_3922_;
                            let _e1722 = phi_6519_;
                            let _e1724 = (_e190 - vec2<f32>(_e209));
                            let _e1742 = mix((mix(_e1722, _e1718, vec4(_e1724.x)) + ((_e1720 - _e1722) * _e1724.y)), (mix(_e1716, _e1720, vec4((1f - _e1724.x))) + ((_e1718 - _e1716) * (1f - _e1724.y))), vec4(step(1f, (_e1724.x + _e1724.y))));
                            let _e1743 = vec4((_e205 == 0u));
                            local_2 = select(_e1742, _e201, _e1743);
                            local_3 = select(_e203, _e1742, _e1743);
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1882 = local_2;
                            phi_3923_ = _e1882;
                            let _e1885 = local_3;
                            phi_3925_ = _e1885;
                            phi_3927_ = (_e205 + 1u);
                        }
                    }
                    if !(_e192) {
                        let _e1927 = local_4;
                        phi_6579_ = _e1927;
                    } else {
                        let _e1751 = local;
                        let _e1753 = local_1;
                        phi_6579_ = mix(_e1751, _e1753, vec4(fract(f32())));
                    }
                    let _e1756 = phi_6579_;
                    phi_6594_ = _e1756;
                    if ((_e169 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e1756.x, _e1756.y, _e1756.z, select(0f, 1f, ((i32((round((_e1756.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e1773 = phi_6594_;
                    phi_6595_ = _e1773;
                    break;
                }
            }
            let _e1775 = phi_6595_;
            let _e1779 = global.member[_e83].member;
            let _e1783 = global.member[_e83].member_3;
            let _e1785 = _e1779.xyz;
            let _e1786 = fma(_e1775.xyz, _e1785, vec3<f32>(0f, 0f, 0f));
            let _e1788 = fma(0f, 0f, _e1775.w);
            let _e1790 = fma(2.0078433f, step(_e1788, -0.50392157f), _e1788);
            let _e1792 = fma(-2.0078433f, step(1.5039216f, _e1790), _e1790);
            let _e1795 = fma(2.0078433f, step(_e1786.x, -1.0039216f), _e1786.x);
            let _e1800 = fma(2.0078433f, step(_e1786.y, -1.0039216f), _e1786.y);
            let _e1805 = fma(2.0078433f, step(_e1786.z, -1.0039216f), _e1786.z);
            let _e1809 = _e1783.xyz;
            let _e1812 = fma((_e1785 - _e1809), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e1795), _e1795), fma(-2.0078433f, step(1.0039216f, _e1800), _e1800), fma(-2.0078433f, step(1.0039216f, _e1805), _e1805), _e1792).xyz, _e1809);
            let _e1813 = fma(0f, 0f, _e1792);
            let _e1816 = fma(2.0078433f, step(_e1812.x, -0.50392157f), _e1812.x);
            let _e1822 = fma(2.0078433f, step(_e1812.y, -0.50392157f), _e1812.y);
            let _e1828 = fma(2.0078433f, step(_e1812.z, -0.50392157f), _e1812.z);
            let _e1833 = fma(2.0078433f, step(_e1813, -0.50392157f), _e1813);
            let _e1836 = clamp(fma(-2.0078433f, step(1.5039216f, _e1833), _e1833), 0f, 1f);
            let _e1837 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e1816), _e1816), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e1822), _e1822), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e1828), _e1828), 0f, 1f), _e1836);
            let _e1842 = vec4<f32>(_e1837.x, _e1837.y, _e1837.z, _e1836);
            let _e1846 = global_3.member[_e75].member_4;
            phi_11533_ = _e1842;
            if (_e1846 > 0u) {
                let _e1867 = (f32(((_e1846 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e1842, vec4<f32>((f32(((_e1846 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e1846 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e1846 >> u32(8u)) & 255u)) * 0.003921569f), _e1867), vec4(_e1867));
            }
            let _e1872 = phi_11533_;
            phi_11534_ = _e1872;
            phi_11535_ = true;
            break;
        }
    }
    let _e1874 = phi_11534_;
    let _e1876 = phi_11535_;
    if !(_e1876) {
        discard;
    }
    global_11 = _e1874;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
