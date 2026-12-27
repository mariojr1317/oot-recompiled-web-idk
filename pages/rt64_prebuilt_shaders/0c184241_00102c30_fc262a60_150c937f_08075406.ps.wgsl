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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: vec4<f32>;

fn function_() {
    var phi_3805_: vec2<f32>;
    var phi_3811_: vec2<f32>;
    var phi_3916_: u32;
    var phi_3917_: u32;
    var phi_3918_: f32;
    var phi_3928_: vec4<f32>;
    var phi_3930_: vec4<f32>;
    var phi_3932_: u32;
    var phi_4051_: i32;
    var phi_4120_: i32;
    var local: bool;
    var phi_4279_: i32;
    var local_1: bool;
    var phi_4348_: i32;
    var local_2: bool;
    var phi_4507_: i32;
    var local_3: bool;
    var phi_4576_: i32;
    var local_4: bool;
    var phi_4735_: i32;
    var local_5: bool;
    var phi_4804_: i32;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;
    var phi_6584_: vec4<f32>;
    var phi_6599_: vec4<f32>;
    var phi_6700_: vec2<f32>;
    var phi_6713_: vec2<f32>;
    var phi_6817_: u32;
    var phi_6818_: u32;
    var phi_6819_: f32;
    var phi_6829_: vec4<f32>;
    var phi_6831_: vec4<f32>;
    var phi_6833_: u32;
    var phi_6952_: i32;
    var phi_7021_: i32;
    var local_8: bool;
    var phi_7180_: i32;
    var local_9: bool;
    var phi_7249_: i32;
    var local_10: bool;
    var phi_7408_: i32;
    var local_11: bool;
    var phi_7477_: i32;
    var local_12: bool;
    var phi_7636_: i32;
    var local_13: bool;
    var phi_7705_: i32;
    var local_14: vec4<f32>;
    var local_15: vec4<f32>;
    var phi_9485_: vec4<f32>;
    var phi_9500_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: vec4<f32>;
    var phi_11536_: bool;
    var local_16: vec4<f32>;
    var local_17: vec4<f32>;
    var local_18: vec4<f32>;
    var local_19: vec4<f32>;
    var local_20: vec4<f32>;
    var local_21: vec4<f32>;

    let _e67 = global_6;
    let _e68 = global_7;
    let _e69 = global_10;
    switch i32(0u) {
        default: {
            let _e72 = dpdx(_e68);
            let _e73 = dpdy(_e68);
            let _e77 = global_3.member[_e69].member;
            if (_e67.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = vec4<f32>();
                phi_11536_ = false;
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
            let _e142 = (_e68 * 0.5f);
            let _e144 = (_e142 * vec2<f32>(_e94, _e98));
            phi_3805_ = _e144;
            if !(((_e139 & 2u) != 0u)) {
                phi_3805_ = (round((_e144 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e150 = phi_3805_;
            phi_3811_ = _e150;
            if ((_e139 & 32u) != 0u) {
                phi_3811_ = (_e150 + vec2<f32>(0.5f, 0.5f));
            }
            let _e155 = phi_3811_;
            let _e161 = ((_e139 & 16u) != 0u);
            if _e161 {
                let _e162 = (_e72 * _e123);
                let _e163 = (_e73 * _e123);
                let _e168 = fma(0.5f, log2(max(dot(_e162, _e162), dot(_e163, _e163))), -0.25f);
                let _e170 = (_e135.z - 1f);
                let _e171 = floor(_e168);
                phi_3916_ = u32(min(_e171, _e170));
                phi_3917_ = u32(min((_e171 + 1f), _e170));
                phi_3918_ = _e168;
            } else {
                phi_3916_ = 0u;
                phi_3917_ = 0u;
                phi_3918_ = f32();
            }
            let _e178 = phi_3916_;
            let _e180 = phi_3917_;
            let _e182 = phi_3918_;
            phi_3928_ = vec4<f32>();
            phi_3930_ = vec4<f32>();
            phi_3932_ = 0u;
            loop {
                let _e185 = phi_3928_;
                let _e187 = phi_3930_;
                let _e189 = phi_3932_;
                local_6 = _e187;
                local_7 = _e185;
                local_18 = _e187;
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
                                phi_4051_ = (_e215 - (_e233 * i32(floor((f32(_e215) / f32(_e233))))));
                                break;
                            } else {
                                phi_4051_ = _e215;
                                break;
                            }
                        }
                    }
                    let _e244 = phi_4051_;
                    let _e248 = i32(round((f32(_e90) * _e199.y)));
                    switch i32(0u) {
                        default: {
                            let _e250 = (_e248 != 0i);
                            local_1 = _e250;
                            local_3 = _e250;
                            local_5 = _e250;
                            if _e250 {
                                phi_4120_ = (_e229 - (_e248 * i32(floor((f32(_e229) / f32(_e248))))));
                                break;
                            } else {
                                phi_4120_ = _e229;
                                break;
                            }
                        }
                    }
                    let _e259 = phi_4120_;
                    let _e264 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e244, _e259)) & _e131) + _e127));
                    let _e265 = (_e201 + vec2<i32>(0i, 1i));
                    let _e269 = i32(clamp(f32(_e265.x), 0f, _e213));
                    let _e273 = i32(clamp(f32(_e265.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e276 = local;
                            if _e276 {
                                phi_4279_ = (_e269 - (_e233 * i32(floor((f32(_e269) / f32(_e233))))));
                                break;
                            } else {
                                phi_4279_ = _e269;
                                break;
                            }
                        }
                    }
                    let _e285 = phi_4279_;
                    switch i32(0u) {
                        default: {
                            let _e288 = local_1;
                            if _e288 {
                                phi_4348_ = (_e273 - (_e248 * i32(floor((f32(_e273) / f32(_e248))))));
                                break;
                            } else {
                                phi_4348_ = _e273;
                                break;
                            }
                        }
                    }
                    let _e297 = phi_4348_;
                    let _e302 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e285, _e297)) & _e131) + _e127));
                    let _e303 = (_e201 + vec2<i32>(1i, 0i));
                    let _e307 = i32(clamp(f32(_e303.x), 0f, _e213));
                    let _e311 = i32(clamp(f32(_e303.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e314 = local_2;
                            if _e314 {
                                phi_4507_ = (_e307 - (_e233 * i32(floor((f32(_e307) / f32(_e233))))));
                                break;
                            } else {
                                phi_4507_ = _e307;
                                break;
                            }
                        }
                    }
                    let _e323 = phi_4507_;
                    switch i32(0u) {
                        default: {
                            let _e326 = local_3;
                            if _e326 {
                                phi_4576_ = (_e311 - (_e248 * i32(floor((f32(_e311) / f32(_e248))))));
                                break;
                            } else {
                                phi_4576_ = _e311;
                                break;
                            }
                        }
                    }
                    let _e335 = phi_4576_;
                    let _e340 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e323, _e335)) & _e131) + _e127));
                    let _e341 = (_e201 + vec2<i32>(1i, 1i));
                    let _e345 = i32(clamp(f32(_e341.x), 0f, _e213));
                    let _e349 = i32(clamp(f32(_e341.y), 0f, _e227));
                    switch i32(0u) {
                        default: {
                            let _e352 = local_4;
                            if _e352 {
                                phi_4735_ = (_e345 - (_e233 * i32(floor((f32(_e345) / f32(_e233))))));
                                break;
                            } else {
                                phi_4735_ = _e345;
                                break;
                            }
                        }
                    }
                    let _e361 = phi_4735_;
                    switch i32(0u) {
                        default: {
                            let _e364 = local_5;
                            if _e364 {
                                phi_4804_ = (_e349 - (_e248 * i32(floor((f32(_e349) / f32(_e248))))));
                                break;
                            } else {
                                phi_4804_ = _e349;
                                break;
                            }
                        }
                    }
                    let _e373 = phi_4804_;
                    let _e378 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e361, _e373)) & _e131) + _e127));
                    let _e379 = bitcast<i32>(_e192);
                    let _e384 = textureLoad(global_4, vec3<i32>(_e264.x, _e264.y, _e379).xy, _e379);
                    let _e389 = textureLoad(global_4, vec3<i32>(_e302.x, _e302.y, _e379).xy, _e379);
                    let _e394 = textureLoad(global_4, vec3<i32>(_e340.x, _e340.y, _e379).xy, _e379);
                    let _e399 = textureLoad(global_4, vec3<i32>(_e378.x, _e378.y, _e379).xy, _e379);
                    let _e401 = (_e198 - vec2<f32>(_e201));
                    let _e419 = mix((mix(_e384, _e394, vec4(_e401.x)) + ((_e389 - _e384) * _e401.y)), (mix(_e399, _e389, vec4((1f - _e401.x))) + ((_e394 - _e399) * (1f - _e401.y))), vec4(step(1f, (_e401.x + _e401.y))));
                    let _e420 = vec4(_e191);
                    local_16 = select(_e419, _e185, _e420);
                    local_17 = select(_e187, _e419, _e420);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e951 = local_16;
                    phi_3928_ = _e951;
                    let _e954 = local_17;
                    phi_3930_ = _e954;
                    phi_3932_ = (_e189 + 1u);
                }
            }
            if !(_e161) {
                let _e974 = local_18;
                phi_6584_ = _e974;
            } else {
                let _e428 = local_6;
                let _e430 = local_7;
                phi_6584_ = mix(_e428, _e430, vec4(fract(_e182)));
            }
            let _e433 = phi_6584_;
            phi_6599_ = _e433;
            if ((_e139 & 1u) != 0u) {
                phi_6599_ = vec4<f32>(_e433.x, _e433.y, _e433.z, select(0f, 1f, ((i32((round((_e433.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e450 = phi_6599_;
            let _e451 = global_3.member[_e69].member_2;
            let _e452 = (_e451 + 1u);
            let _e456 = global_1.member[_e452].member_5;
            let _e460 = global_1.member[_e452].member_6;
            let _e464 = global_1.member[_e452].member_7;
            let _e468 = global_1.member[_e452].member_8;
            let _e472 = global_1.member[_e452].member_9;
            let _e476 = global_1.member[_e452].member_10;
            let _e480 = global_1.member[_e452].member_11;
            let _e484 = global_1.member[_e452].member_12;
            let _e485 = global_3.member[_e69].member_2;
            let _e486 = (_e485 + 1u);
            let _e490 = global_2.member[_e486].member;
            let _e494 = global_2.member[_e486].member_1;
            let _e498 = global_2.member[_e486].member_2;
            let _e502 = global_2.member[_e486].member_3;
            let _e506 = global_2.member[_e486].member_4;
            let _e510 = global_2.member[_e486].member_6;
            let _e514 = (_e142 * vec2<f32>(_e464, _e468));
            phi_6700_ = _e514;
            if !(((_e510 & 2u) != 0u)) {
                phi_6700_ = (round((_e514 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e520 = phi_6700_;
            phi_6713_ = _e520;
            if ((_e510 & 32u) != 0u) {
                phi_6713_ = (_e520 + vec2<f32>(0.5f, 0.5f));
            }
            let _e525 = phi_6713_;
            let _e531 = ((_e510 & 16u) != 0u);
            if _e531 {
                let _e532 = (_e72 * _e494);
                let _e533 = (_e73 * _e494);
                let _e538 = fma(0.5f, log2(max(dot(_e532, _e532), dot(_e533, _e533))), -0.25f);
                let _e540 = (_e506.z - 1f);
                let _e541 = floor(_e538);
                phi_6817_ = u32(min(_e541, _e540));
                phi_6818_ = u32(min((_e541 + 1f), _e540));
                phi_6819_ = _e538;
            } else {
                phi_6817_ = 0u;
                phi_6818_ = 0u;
                phi_6819_ = f32();
            }
            let _e548 = phi_6817_;
            let _e550 = phi_6818_;
            let _e552 = phi_6819_;
            phi_6829_ = vec4<f32>();
            phi_6831_ = vec4<f32>();
            phi_6833_ = 0u;
            loop {
                let _e555 = phi_6829_;
                let _e557 = phi_6831_;
                let _e559 = phi_6833_;
                local_14 = _e557;
                local_15 = _e555;
                local_21 = _e557;
                if (_e559 < select(1u, 2u, _e531)) {
                    let _e561 = (_e559 == 0u);
                    let _e562 = select(_e550, _e548, _e561);
                    let _e567 = vec2(f32((1u << u32((_e562 & 31u)))));
                    let _e568 = (fma(_e525, _e494, ((vec2<f32>(_e472, _e476) * _e490) * vec2<f32>(-0.25f, -0.25f))) / _e567);
                    let _e569 = (_e494 / _e567);
                    let _e571 = vec2<i32>(floor(_e568));
                    let _e583 = (fma(round((_e569.x * _e480)), 0.25f, (round((_e569.x * _e472)) * -0.25f)) + round((_e569.x - 1f)));
                    let _e585 = i32(clamp(f32(_e571.x), 0f, _e583));
                    let _e597 = (fma(round((_e569.y * _e484)), 0.25f, (round((_e569.y * _e476)) * -0.25f)) + round((_e569.y - 1f)));
                    let _e599 = i32(clamp(f32(_e571.y), 0f, _e597));
                    let _e603 = i32(round((f32(_e456) * _e569.x)));
                    switch i32(0u) {
                        default: {
                            let _e605 = (_e603 != 0i);
                            local_8 = _e605;
                            local_10 = _e605;
                            local_12 = _e605;
                            if _e605 {
                                phi_6952_ = (_e585 - (_e603 * i32(floor((f32(_e585) / f32(_e603))))));
                                break;
                            } else {
                                phi_6952_ = _e585;
                                break;
                            }
                        }
                    }
                    let _e614 = phi_6952_;
                    let _e618 = i32(round((f32(_e460) * _e569.y)));
                    switch i32(0u) {
                        default: {
                            let _e620 = (_e618 != 0i);
                            local_9 = _e620;
                            local_11 = _e620;
                            local_13 = _e620;
                            if _e620 {
                                phi_7021_ = (_e599 - (_e618 * i32(floor((f32(_e599) / f32(_e618))))));
                                break;
                            } else {
                                phi_7021_ = _e599;
                                break;
                            }
                        }
                    }
                    let _e629 = phi_7021_;
                    let _e634 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e614, _e629)) & _e502) + _e498));
                    let _e635 = (_e571 + vec2<i32>(0i, 1i));
                    let _e639 = i32(clamp(f32(_e635.x), 0f, _e583));
                    let _e643 = i32(clamp(f32(_e635.y), 0f, _e597));
                    switch i32(0u) {
                        default: {
                            let _e646 = local_8;
                            if _e646 {
                                phi_7180_ = (_e639 - (_e603 * i32(floor((f32(_e639) / f32(_e603))))));
                                break;
                            } else {
                                phi_7180_ = _e639;
                                break;
                            }
                        }
                    }
                    let _e655 = phi_7180_;
                    switch i32(0u) {
                        default: {
                            let _e658 = local_9;
                            if _e658 {
                                phi_7249_ = (_e643 - (_e618 * i32(floor((f32(_e643) / f32(_e618))))));
                                break;
                            } else {
                                phi_7249_ = _e643;
                                break;
                            }
                        }
                    }
                    let _e667 = phi_7249_;
                    let _e672 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e655, _e667)) & _e502) + _e498));
                    let _e673 = (_e571 + vec2<i32>(1i, 0i));
                    let _e677 = i32(clamp(f32(_e673.x), 0f, _e583));
                    let _e681 = i32(clamp(f32(_e673.y), 0f, _e597));
                    switch i32(0u) {
                        default: {
                            let _e684 = local_10;
                            if _e684 {
                                phi_7408_ = (_e677 - (_e603 * i32(floor((f32(_e677) / f32(_e603))))));
                                break;
                            } else {
                                phi_7408_ = _e677;
                                break;
                            }
                        }
                    }
                    let _e693 = phi_7408_;
                    switch i32(0u) {
                        default: {
                            let _e696 = local_11;
                            if _e696 {
                                phi_7477_ = (_e681 - (_e618 * i32(floor((f32(_e681) / f32(_e618))))));
                                break;
                            } else {
                                phi_7477_ = _e681;
                                break;
                            }
                        }
                    }
                    let _e705 = phi_7477_;
                    let _e710 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e693, _e705)) & _e502) + _e498));
                    let _e711 = (_e571 + vec2<i32>(1i, 1i));
                    let _e715 = i32(clamp(f32(_e711.x), 0f, _e583));
                    let _e719 = i32(clamp(f32(_e711.y), 0f, _e597));
                    switch i32(0u) {
                        default: {
                            let _e722 = local_12;
                            if _e722 {
                                phi_7636_ = (_e715 - (_e603 * i32(floor((f32(_e715) / f32(_e603))))));
                                break;
                            } else {
                                phi_7636_ = _e715;
                                break;
                            }
                        }
                    }
                    let _e731 = phi_7636_;
                    switch i32(0u) {
                        default: {
                            let _e734 = local_13;
                            if _e734 {
                                phi_7705_ = (_e719 - (_e618 * i32(floor((f32(_e719) / f32(_e618))))));
                                break;
                            } else {
                                phi_7705_ = _e719;
                                break;
                            }
                        }
                    }
                    let _e743 = phi_7705_;
                    let _e748 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e731, _e743)) & _e502) + _e498));
                    let _e749 = bitcast<i32>(_e562);
                    let _e754 = textureLoad(global_5, vec3<i32>(_e634.x, _e634.y, _e749).xy, _e749);
                    let _e759 = textureLoad(global_5, vec3<i32>(_e672.x, _e672.y, _e749).xy, _e749);
                    let _e764 = textureLoad(global_5, vec3<i32>(_e710.x, _e710.y, _e749).xy, _e749);
                    let _e769 = textureLoad(global_5, vec3<i32>(_e748.x, _e748.y, _e749).xy, _e749);
                    let _e771 = (_e568 - vec2<f32>(_e571));
                    let _e789 = mix((mix(_e754, _e764, vec4(_e771.x)) + ((_e759 - _e754) * _e771.y)), (mix(_e769, _e759, vec4((1f - _e771.x))) + ((_e764 - _e769) * (1f - _e771.y))), vec4(step(1f, (_e771.x + _e771.y))));
                    let _e790 = vec4(_e561);
                    local_19 = select(_e789, _e555, _e790);
                    local_20 = select(_e557, _e789, _e790);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e983 = local_19;
                    phi_6829_ = _e983;
                    let _e986 = local_20;
                    phi_6831_ = _e986;
                    phi_6833_ = (_e559 + 1u);
                }
            }
            if !(_e531) {
                let _e1006 = local_21;
                phi_9485_ = _e1006;
            } else {
                let _e798 = local_14;
                let _e800 = local_15;
                phi_9485_ = mix(_e798, _e800, vec4(fract(_e552)));
            }
            let _e803 = phi_9485_;
            phi_9500_ = _e803;
            if ((_e510 & 1u) != 0u) {
                phi_9500_ = vec4<f32>(_e803.x, _e803.y, _e803.z, select(0f, 1f, ((i32((round((_e803.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e820 = phi_9500_;
            let _e824 = global.member[_e77].member;
            let _e828 = global.member[_e77].member_3;
            let _e830 = _e450.xyz;
            let _e834 = fma((_e820.xyz - _e830), vec3(_e828.w), _e830);
            let _e838 = fma((_e820.w - _e450.w), _e828.w, _e450.w);
            let _e840 = fma(2.0078433f, step(_e838, -0.50392157f), _e838);
            let _e842 = fma(-2.0078433f, step(1.5039216f, _e840), _e840);
            let _e845 = fma(2.0078433f, step(_e834.x, -1.0039216f), _e834.x);
            let _e850 = fma(2.0078433f, step(_e834.y, -1.0039216f), _e834.y);
            let _e855 = fma(2.0078433f, step(_e834.z, -1.0039216f), _e834.z);
            let _e860 = _e828.xyz;
            let _e863 = fma((_e824.xyz - _e860), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e845), _e845), fma(-2.0078433f, step(1.0039216f, _e850), _e850), fma(-2.0078433f, step(1.0039216f, _e855), _e855), _e842).xyz, _e860);
            let _e865 = fma(_e842, _e824.w, 0f);
            let _e868 = fma(2.0078433f, step(_e863.x, -0.50392157f), _e863.x);
            let _e874 = fma(2.0078433f, step(_e863.y, -0.50392157f), _e863.y);
            let _e880 = fma(2.0078433f, step(_e863.z, -0.50392157f), _e863.z);
            let _e885 = fma(2.0078433f, step(_e865, -0.50392157f), _e865);
            let _e888 = clamp(fma(-2.0078433f, step(1.5039216f, _e885), _e885), 0f, 1f);
            let _e894 = global.member[_e77].member_5[3i];
            if (clamp(_e842, 0f, 1f) < _e894) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = vec4<f32>();
                phi_11536_ = false;
                break;
            }
            let _e896 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e868), _e868), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e874), _e874), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e880), _e880), 0f, 1f), _e888);
            let _e906 = vec4<f32>(_e896.x, _e896.y, _e896.z, 0.02745098f);
            let _e910 = global_3.member[_e69].member_4;
            phi_11533_ = _e906;
            if (_e910 > 0u) {
                let _e931 = (f32(((_e910 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e906, vec4<f32>((f32(((_e910 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e910 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e910 >> u32(8u)) & 255u)) * 0.003921569f), _e931), vec4(_e931));
            }
            let _e936 = phi_11533_;
            phi_11534_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e888);
            phi_11535_ = _e936;
            phi_11536_ = true;
            break;
        }
    }
    let _e938 = phi_11534_;
    let _e940 = phi_11535_;
    let _e942 = phi_11536_;
    if !(_e942) {
        discard;
    }
    global_11 = _e940;
    global_12 = _e938;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: vec4<f32>, @location(3) @interpolate(flat) param_4: u32) -> FragmentOutput {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    global_10 = param_4;
    function_();
    let _e12 = global_11;
    let _e13 = global_12;
    return FragmentOutput(_e12, _e13);
}
