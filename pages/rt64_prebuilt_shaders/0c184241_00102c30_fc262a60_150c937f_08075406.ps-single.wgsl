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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;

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
    var phi_11538_: vec4<f32>;
    var phi_11539_: vec4<f32>;
    var phi_11540_: bool;
    var local_16: vec4<f32>;
    var local_17: vec4<f32>;
    var local_18: vec4<f32>;
    var local_19: vec4<f32>;
    var local_20: vec4<f32>;
    var local_21: vec4<f32>;

    let _e64 = global_6;
    let _e65 = global_7;
    let _e66 = global_10;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e65);
            let _e70 = dpdy(_e65);
            let _e74 = global_3.member[_e66].member;
            if (_e64.z > 0.9980469f) {
                phi_11539_ = vec4<f32>();
                phi_11540_ = false;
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
            let _e111 = global_1.member[_e79].member_12;
            let _e112 = global_3.member[_e66].member_2;
            let _e116 = global_2.member[_e112].member;
            let _e120 = global_2.member[_e112].member_1;
            let _e124 = global_2.member[_e112].member_2;
            let _e128 = global_2.member[_e112].member_3;
            let _e132 = global_2.member[_e112].member_4;
            let _e136 = global_2.member[_e112].member_6;
            let _e139 = (_e65 * 0.5f);
            let _e141 = (_e139 * vec2<f32>(_e91, _e95));
            phi_3805_ = _e141;
            if !(((_e136 & 2u) != 0u)) {
                phi_3805_ = (round((_e141 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e147 = phi_3805_;
            phi_3811_ = _e147;
            if ((_e136 & 32u) != 0u) {
                phi_3811_ = (_e147 + vec2<f32>(0.5f, 0.5f));
            }
            let _e152 = phi_3811_;
            let _e158 = ((_e136 & 16u) != 0u);
            if _e158 {
                let _e159 = (_e69 * _e120);
                let _e160 = (_e70 * _e120);
                let _e165 = fma(0.5f, log2(max(dot(_e159, _e159), dot(_e160, _e160))), -0.25f);
                let _e167 = (_e132.z - 1f);
                let _e168 = floor(_e165);
                phi_3916_ = u32(min(_e168, _e167));
                phi_3917_ = u32(min((_e168 + 1f), _e167));
                phi_3918_ = _e165;
            } else {
                phi_3916_ = 0u;
                phi_3917_ = 0u;
                phi_3918_ = f32();
            }
            let _e175 = phi_3916_;
            let _e177 = phi_3917_;
            let _e179 = phi_3918_;
            phi_3928_ = vec4<f32>();
            phi_3930_ = vec4<f32>();
            phi_3932_ = 0u;
            loop {
                let _e182 = phi_3928_;
                let _e184 = phi_3930_;
                let _e186 = phi_3932_;
                local_6 = _e184;
                local_7 = _e182;
                local_18 = _e184;
                if (_e186 < select(1u, 2u, _e158)) {
                    let _e188 = (_e186 == 0u);
                    let _e189 = select(_e177, _e175, _e188);
                    let _e194 = vec2(f32((1u << u32((_e189 & 31u)))));
                    let _e195 = (fma(_e152, _e120, ((vec2<f32>(_e99, _e103) * _e116) * vec2<f32>(-0.25f, -0.25f))) / _e194);
                    let _e196 = (_e120 / _e194);
                    let _e198 = vec2<i32>(floor(_e195));
                    let _e210 = (fma(round((_e196.x * _e107)), 0.25f, (round((_e196.x * _e99)) * -0.25f)) + round((_e196.x - 1f)));
                    let _e212 = i32(clamp(f32(_e198.x), 0f, _e210));
                    let _e224 = (fma(round((_e196.y * _e111)), 0.25f, (round((_e196.y * _e103)) * -0.25f)) + round((_e196.y - 1f)));
                    let _e226 = i32(clamp(f32(_e198.y), 0f, _e224));
                    let _e230 = i32(round((f32(_e83) * _e196.x)));
                    switch i32(0u) {
                        default: {
                            let _e232 = (_e230 != 0i);
                            local = _e232;
                            local_2 = _e232;
                            local_4 = _e232;
                            if _e232 {
                                phi_4051_ = (_e212 - (_e230 * i32(floor((f32(_e212) / f32(_e230))))));
                                break;
                            } else {
                                phi_4051_ = _e212;
                                break;
                            }
                        }
                    }
                    let _e241 = phi_4051_;
                    let _e245 = i32(round((f32(_e87) * _e196.y)));
                    switch i32(0u) {
                        default: {
                            let _e247 = (_e245 != 0i);
                            local_1 = _e247;
                            local_3 = _e247;
                            local_5 = _e247;
                            if _e247 {
                                phi_4120_ = (_e226 - (_e245 * i32(floor((f32(_e226) / f32(_e245))))));
                                break;
                            } else {
                                phi_4120_ = _e226;
                                break;
                            }
                        }
                    }
                    let _e256 = phi_4120_;
                    let _e261 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e241, _e256)) & _e128) + _e124));
                    let _e262 = (_e198 + vec2<i32>(0i, 1i));
                    let _e266 = i32(clamp(f32(_e262.x), 0f, _e210));
                    let _e270 = i32(clamp(f32(_e262.y), 0f, _e224));
                    switch i32(0u) {
                        default: {
                            let _e273 = local;
                            if _e273 {
                                phi_4279_ = (_e266 - (_e230 * i32(floor((f32(_e266) / f32(_e230))))));
                                break;
                            } else {
                                phi_4279_ = _e266;
                                break;
                            }
                        }
                    }
                    let _e282 = phi_4279_;
                    switch i32(0u) {
                        default: {
                            let _e285 = local_1;
                            if _e285 {
                                phi_4348_ = (_e270 - (_e245 * i32(floor((f32(_e270) / f32(_e245))))));
                                break;
                            } else {
                                phi_4348_ = _e270;
                                break;
                            }
                        }
                    }
                    let _e294 = phi_4348_;
                    let _e299 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e282, _e294)) & _e128) + _e124));
                    let _e300 = (_e198 + vec2<i32>(1i, 0i));
                    let _e304 = i32(clamp(f32(_e300.x), 0f, _e210));
                    let _e308 = i32(clamp(f32(_e300.y), 0f, _e224));
                    switch i32(0u) {
                        default: {
                            let _e311 = local_2;
                            if _e311 {
                                phi_4507_ = (_e304 - (_e230 * i32(floor((f32(_e304) / f32(_e230))))));
                                break;
                            } else {
                                phi_4507_ = _e304;
                                break;
                            }
                        }
                    }
                    let _e320 = phi_4507_;
                    switch i32(0u) {
                        default: {
                            let _e323 = local_3;
                            if _e323 {
                                phi_4576_ = (_e308 - (_e245 * i32(floor((f32(_e308) / f32(_e245))))));
                                break;
                            } else {
                                phi_4576_ = _e308;
                                break;
                            }
                        }
                    }
                    let _e332 = phi_4576_;
                    let _e337 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e320, _e332)) & _e128) + _e124));
                    let _e338 = (_e198 + vec2<i32>(1i, 1i));
                    let _e342 = i32(clamp(f32(_e338.x), 0f, _e210));
                    let _e346 = i32(clamp(f32(_e338.y), 0f, _e224));
                    switch i32(0u) {
                        default: {
                            let _e349 = local_4;
                            if _e349 {
                                phi_4735_ = (_e342 - (_e230 * i32(floor((f32(_e342) / f32(_e230))))));
                                break;
                            } else {
                                phi_4735_ = _e342;
                                break;
                            }
                        }
                    }
                    let _e358 = phi_4735_;
                    switch i32(0u) {
                        default: {
                            let _e361 = local_5;
                            if _e361 {
                                phi_4804_ = (_e346 - (_e245 * i32(floor((f32(_e346) / f32(_e245))))));
                                break;
                            } else {
                                phi_4804_ = _e346;
                                break;
                            }
                        }
                    }
                    let _e370 = phi_4804_;
                    let _e375 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e358, _e370)) & _e128) + _e124));
                    let _e376 = bitcast<i32>(_e189);
                    let _e381 = textureLoad(global_4, vec3<i32>(_e261.x, _e261.y, _e376).xy, _e376);
                    let _e386 = textureLoad(global_4, vec3<i32>(_e299.x, _e299.y, _e376).xy, _e376);
                    let _e391 = textureLoad(global_4, vec3<i32>(_e337.x, _e337.y, _e376).xy, _e376);
                    let _e396 = textureLoad(global_4, vec3<i32>(_e375.x, _e375.y, _e376).xy, _e376);
                    let _e398 = (_e195 - vec2<f32>(_e198));
                    let _e416 = mix((mix(_e381, _e391, vec4(_e398.x)) + ((_e386 - _e381) * _e398.y)), (mix(_e396, _e386, vec4((1f - _e398.x))) + ((_e391 - _e396) * (1f - _e398.y))), vec4(step(1f, (_e398.x + _e398.y))));
                    let _e417 = vec4(_e188);
                    local_16 = select(_e416, _e182, _e417);
                    local_17 = select(_e184, _e416, _e417);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e941 = local_16;
                    phi_3928_ = _e941;
                    let _e944 = local_17;
                    phi_3930_ = _e944;
                    phi_3932_ = (_e186 + 1u);
                }
            }
            if !(_e158) {
                let _e964 = local_18;
                phi_6584_ = _e964;
            } else {
                let _e425 = local_6;
                let _e427 = local_7;
                phi_6584_ = mix(_e425, _e427, vec4(fract(_e179)));
            }
            let _e430 = phi_6584_;
            phi_6599_ = _e430;
            if ((_e136 & 1u) != 0u) {
                phi_6599_ = vec4<f32>(_e430.x, _e430.y, _e430.z, select(0f, 1f, ((i32((round((_e430.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e447 = phi_6599_;
            let _e448 = global_3.member[_e66].member_2;
            let _e449 = (_e448 + 1u);
            let _e453 = global_1.member[_e449].member_5;
            let _e457 = global_1.member[_e449].member_6;
            let _e461 = global_1.member[_e449].member_7;
            let _e465 = global_1.member[_e449].member_8;
            let _e469 = global_1.member[_e449].member_9;
            let _e473 = global_1.member[_e449].member_10;
            let _e477 = global_1.member[_e449].member_11;
            let _e481 = global_1.member[_e449].member_12;
            let _e482 = global_3.member[_e66].member_2;
            let _e483 = (_e482 + 1u);
            let _e487 = global_2.member[_e483].member;
            let _e491 = global_2.member[_e483].member_1;
            let _e495 = global_2.member[_e483].member_2;
            let _e499 = global_2.member[_e483].member_3;
            let _e503 = global_2.member[_e483].member_4;
            let _e507 = global_2.member[_e483].member_6;
            let _e511 = (_e139 * vec2<f32>(_e461, _e465));
            phi_6700_ = _e511;
            if !(((_e507 & 2u) != 0u)) {
                phi_6700_ = (round((_e511 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e517 = phi_6700_;
            phi_6713_ = _e517;
            if ((_e507 & 32u) != 0u) {
                phi_6713_ = (_e517 + vec2<f32>(0.5f, 0.5f));
            }
            let _e522 = phi_6713_;
            let _e528 = ((_e507 & 16u) != 0u);
            if _e528 {
                let _e529 = (_e69 * _e491);
                let _e530 = (_e70 * _e491);
                let _e535 = fma(0.5f, log2(max(dot(_e529, _e529), dot(_e530, _e530))), -0.25f);
                let _e537 = (_e503.z - 1f);
                let _e538 = floor(_e535);
                phi_6817_ = u32(min(_e538, _e537));
                phi_6818_ = u32(min((_e538 + 1f), _e537));
                phi_6819_ = _e535;
            } else {
                phi_6817_ = 0u;
                phi_6818_ = 0u;
                phi_6819_ = f32();
            }
            let _e545 = phi_6817_;
            let _e547 = phi_6818_;
            let _e549 = phi_6819_;
            phi_6829_ = vec4<f32>();
            phi_6831_ = vec4<f32>();
            phi_6833_ = 0u;
            loop {
                let _e552 = phi_6829_;
                let _e554 = phi_6831_;
                let _e556 = phi_6833_;
                local_14 = _e554;
                local_15 = _e552;
                local_21 = _e554;
                if (_e556 < select(1u, 2u, _e528)) {
                    let _e558 = (_e556 == 0u);
                    let _e559 = select(_e547, _e545, _e558);
                    let _e564 = vec2(f32((1u << u32((_e559 & 31u)))));
                    let _e565 = (fma(_e522, _e491, ((vec2<f32>(_e469, _e473) * _e487) * vec2<f32>(-0.25f, -0.25f))) / _e564);
                    let _e566 = (_e491 / _e564);
                    let _e568 = vec2<i32>(floor(_e565));
                    let _e580 = (fma(round((_e566.x * _e477)), 0.25f, (round((_e566.x * _e469)) * -0.25f)) + round((_e566.x - 1f)));
                    let _e582 = i32(clamp(f32(_e568.x), 0f, _e580));
                    let _e594 = (fma(round((_e566.y * _e481)), 0.25f, (round((_e566.y * _e473)) * -0.25f)) + round((_e566.y - 1f)));
                    let _e596 = i32(clamp(f32(_e568.y), 0f, _e594));
                    let _e600 = i32(round((f32(_e453) * _e566.x)));
                    switch i32(0u) {
                        default: {
                            let _e602 = (_e600 != 0i);
                            local_8 = _e602;
                            local_10 = _e602;
                            local_12 = _e602;
                            if _e602 {
                                phi_6952_ = (_e582 - (_e600 * i32(floor((f32(_e582) / f32(_e600))))));
                                break;
                            } else {
                                phi_6952_ = _e582;
                                break;
                            }
                        }
                    }
                    let _e611 = phi_6952_;
                    let _e615 = i32(round((f32(_e457) * _e566.y)));
                    switch i32(0u) {
                        default: {
                            let _e617 = (_e615 != 0i);
                            local_9 = _e617;
                            local_11 = _e617;
                            local_13 = _e617;
                            if _e617 {
                                phi_7021_ = (_e596 - (_e615 * i32(floor((f32(_e596) / f32(_e615))))));
                                break;
                            } else {
                                phi_7021_ = _e596;
                                break;
                            }
                        }
                    }
                    let _e626 = phi_7021_;
                    let _e631 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e611, _e626)) & _e499) + _e495));
                    let _e632 = (_e568 + vec2<i32>(0i, 1i));
                    let _e636 = i32(clamp(f32(_e632.x), 0f, _e580));
                    let _e640 = i32(clamp(f32(_e632.y), 0f, _e594));
                    switch i32(0u) {
                        default: {
                            let _e643 = local_8;
                            if _e643 {
                                phi_7180_ = (_e636 - (_e600 * i32(floor((f32(_e636) / f32(_e600))))));
                                break;
                            } else {
                                phi_7180_ = _e636;
                                break;
                            }
                        }
                    }
                    let _e652 = phi_7180_;
                    switch i32(0u) {
                        default: {
                            let _e655 = local_9;
                            if _e655 {
                                phi_7249_ = (_e640 - (_e615 * i32(floor((f32(_e640) / f32(_e615))))));
                                break;
                            } else {
                                phi_7249_ = _e640;
                                break;
                            }
                        }
                    }
                    let _e664 = phi_7249_;
                    let _e669 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e652, _e664)) & _e499) + _e495));
                    let _e670 = (_e568 + vec2<i32>(1i, 0i));
                    let _e674 = i32(clamp(f32(_e670.x), 0f, _e580));
                    let _e678 = i32(clamp(f32(_e670.y), 0f, _e594));
                    switch i32(0u) {
                        default: {
                            let _e681 = local_10;
                            if _e681 {
                                phi_7408_ = (_e674 - (_e600 * i32(floor((f32(_e674) / f32(_e600))))));
                                break;
                            } else {
                                phi_7408_ = _e674;
                                break;
                            }
                        }
                    }
                    let _e690 = phi_7408_;
                    switch i32(0u) {
                        default: {
                            let _e693 = local_11;
                            if _e693 {
                                phi_7477_ = (_e678 - (_e615 * i32(floor((f32(_e678) / f32(_e615))))));
                                break;
                            } else {
                                phi_7477_ = _e678;
                                break;
                            }
                        }
                    }
                    let _e702 = phi_7477_;
                    let _e707 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e690, _e702)) & _e499) + _e495));
                    let _e708 = (_e568 + vec2<i32>(1i, 1i));
                    let _e712 = i32(clamp(f32(_e708.x), 0f, _e580));
                    let _e716 = i32(clamp(f32(_e708.y), 0f, _e594));
                    switch i32(0u) {
                        default: {
                            let _e719 = local_12;
                            if _e719 {
                                phi_7636_ = (_e712 - (_e600 * i32(floor((f32(_e712) / f32(_e600))))));
                                break;
                            } else {
                                phi_7636_ = _e712;
                                break;
                            }
                        }
                    }
                    let _e728 = phi_7636_;
                    switch i32(0u) {
                        default: {
                            let _e731 = local_13;
                            if _e731 {
                                phi_7705_ = (_e716 - (_e615 * i32(floor((f32(_e716) / f32(_e615))))));
                                break;
                            } else {
                                phi_7705_ = _e716;
                                break;
                            }
                        }
                    }
                    let _e740 = phi_7705_;
                    let _e745 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e728, _e740)) & _e499) + _e495));
                    let _e746 = bitcast<i32>(_e559);
                    let _e751 = textureLoad(global_5, vec3<i32>(_e631.x, _e631.y, _e746).xy, _e746);
                    let _e756 = textureLoad(global_5, vec3<i32>(_e669.x, _e669.y, _e746).xy, _e746);
                    let _e761 = textureLoad(global_5, vec3<i32>(_e707.x, _e707.y, _e746).xy, _e746);
                    let _e766 = textureLoad(global_5, vec3<i32>(_e745.x, _e745.y, _e746).xy, _e746);
                    let _e768 = (_e565 - vec2<f32>(_e568));
                    let _e786 = mix((mix(_e751, _e761, vec4(_e768.x)) + ((_e756 - _e751) * _e768.y)), (mix(_e766, _e756, vec4((1f - _e768.x))) + ((_e761 - _e766) * (1f - _e768.y))), vec4(step(1f, (_e768.x + _e768.y))));
                    let _e787 = vec4(_e558);
                    local_19 = select(_e786, _e552, _e787);
                    local_20 = select(_e554, _e786, _e787);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e973 = local_19;
                    phi_6829_ = _e973;
                    let _e976 = local_20;
                    phi_6831_ = _e976;
                    phi_6833_ = (_e556 + 1u);
                }
            }
            if !(_e528) {
                let _e996 = local_21;
                phi_9485_ = _e996;
            } else {
                let _e795 = local_14;
                let _e797 = local_15;
                phi_9485_ = mix(_e795, _e797, vec4(fract(_e549)));
            }
            let _e800 = phi_9485_;
            phi_9500_ = _e800;
            if ((_e507 & 1u) != 0u) {
                phi_9500_ = vec4<f32>(_e800.x, _e800.y, _e800.z, select(0f, 1f, ((i32((round((_e800.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e817 = phi_9500_;
            let _e821 = global.member[_e74].member;
            let _e825 = global.member[_e74].member_3;
            let _e827 = _e447.xyz;
            let _e831 = fma((_e817.xyz - _e827), vec3(_e825.w), _e827);
            let _e835 = fma((_e817.w - _e447.w), _e825.w, _e447.w);
            let _e837 = fma(2.0078433f, step(_e835, -0.50392157f), _e835);
            let _e839 = fma(-2.0078433f, step(1.5039216f, _e837), _e837);
            let _e842 = fma(2.0078433f, step(_e831.x, -1.0039216f), _e831.x);
            let _e847 = fma(2.0078433f, step(_e831.y, -1.0039216f), _e831.y);
            let _e852 = fma(2.0078433f, step(_e831.z, -1.0039216f), _e831.z);
            let _e857 = _e825.xyz;
            let _e860 = fma((_e821.xyz - _e857), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e842), _e842), fma(-2.0078433f, step(1.0039216f, _e847), _e847), fma(-2.0078433f, step(1.0039216f, _e852), _e852), _e839).xyz, _e857);
            let _e862 = fma(_e839, _e821.w, 0f);
            let _e865 = fma(2.0078433f, step(_e860.x, -0.50392157f), _e860.x);
            let _e871 = fma(2.0078433f, step(_e860.y, -0.50392157f), _e860.y);
            let _e877 = fma(2.0078433f, step(_e860.z, -0.50392157f), _e860.z);
            let _e882 = fma(2.0078433f, step(_e862, -0.50392157f), _e862);
            let _e885 = clamp(fma(-2.0078433f, step(1.5039216f, _e882), _e882), 0f, 1f);
            let _e891 = global.member[_e74].member_5[3i];
            if (clamp(_e839, 0f, 1f) < _e891) {
                phi_11539_ = vec4<f32>();
                phi_11540_ = false;
                break;
            }
            let _e893 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e865), _e865), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e871), _e871), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e877), _e877), 0f, 1f), _e885);
            let _e898 = vec4<f32>(_e893.x, _e893.y, _e893.z, _e885);
            let _e902 = global_3.member[_e66].member_4;
            phi_11538_ = _e898;
            if (_e902 > 0u) {
                let _e923 = (f32(((_e902 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11538_ = mix(_e898, vec4<f32>((f32(((_e902 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e902 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e902 >> u32(8u)) & 255u)) * 0.003921569f), _e923), vec4(_e923));
            }
            let _e928 = phi_11538_;
            phi_11539_ = _e928;
            phi_11540_ = true;
            break;
        }
    }
    let _e930 = phi_11539_;
    let _e932 = phi_11540_;
    if !(_e932) {
        discard;
    }
    global_11 = _e930;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: vec4<f32>, @location(3) @interpolate(flat) param_4: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    global_10 = param_4;
    function_();
    let _e11 = global_11;
    return _e11;
}
