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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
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
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
@group(3) @binding(0)
var<uniform> global_8: type_30;
var<private> global_9: vec4<f32>;
var<private> global_10: vec2<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: u32;
var<private> global_13: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_4: vec4<f32>;
    var local_5: vec4<f32>;

    let _e64 = global_9;
    let _e65 = global_10;
    let _e66 = global_12;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e65);
            let _e70 = dpdy(_e65);
            let _e74 = global_3.member[_e66].member;
            if (_e64.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e79 = global_8.member_1;
            let _e80 = _e79.yy;
            let _e82 = global_8.member_2;
            let _e83 = vec2<f32>(_e82, 0f);
            let _e84 = (floor(_e64.xy) + _e83);
            let _e88 = fma(-(floor((_e84 / _e80))), _e80, _e84);
            let _e93 = (select(_e88, (_e88 - _e80), (_e88 > (_e80 - vec2<f32>(0.015625f, 0.015625f)))) - _e83);
            let _e102 = vec2<f32>(_e69.x, _e70.y);
            let _e107 = fma(-(min(_e102, vec2<f32>(0f, 0f))), _e80, _e65);
            let _e111 = global_3.member[_e66].member_5;
            let _e115 = global_3.member[_e66].member_6;
            let _e119 = global_3.member[_e66].member_7;
            let _e123 = global_3.member[_e66].member_8;
            let _e124 = vec2<f32>(_e119, _e123);
            phi_672_ = fma(-((vec2<f32>((_e93.x + _e82), _e93.y) % _e80)), _e102, _e65);
            if any((_e124 != vec2<f32>(0f, 0f))) {
                let _e127 = vec2<f32>(_e111, _e115);
                phi_672_ = fma(floor((((_e65 + ((_e69 + _e70) * 0.5f)) - _e127) / (_e124 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e124 == vec2<f32>(0f, 0f)))))), _e124, _e127);
            }
            let _e139 = phi_672_;
            let _e143 = global_3.member[_e66].member_2;
            let _e147 = global_1.member[_e143].member_7;
            let _e151 = global_1.member[_e143].member_8;
            let _e155 = global_1.member[_e143].member_9;
            let _e159 = global_1.member[_e143].member_10;
            let _e160 = global_3.member[_e66].member_2;
            let _e164 = global_2.member[_e160].member;
            let _e168 = global_2.member[_e160].member_1;
            let _e172 = global_2.member[_e160].member_4;
            let _e176 = global_2.member[_e160].member_6;
            let _e178 = ((_e176 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e184 = ((select(_e139, _e107, vec2(_e178)) * 1f) * vec2<f32>(_e147, _e151));
                    phi_3800_ = _e184;
                    if !(_e178) {
                        phi_3800_ = (round((_e184 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e190 = phi_3800_;
                    phi_3806_ = _e190;
                    if ((_e176 & 32u) != 0u) {
                        phi_3806_ = (_e190 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e195 = phi_3806_;
                    let _e199 = fma(_e195, _e168, ((vec2<f32>(_e155, _e159) * _e164) * vec2<f32>(-0.25f, -0.25f)));
                    let _e201 = ((_e176 & 16u) != 0u);
                    if _e201 {
                        let _e202 = _e172.xy;
                        let _e204 = (_e202 / _e168);
                        let _e207 = textureSampleGrad(global_4, global_6, (_e199 / _e202), (_e69 / _e204), (_e70 / _e204));
                        phi_6595_ = _e207;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e210 = phi_3923_;
                        let _e212 = phi_3925_;
                        let _e214 = phi_3927_;
                        local = _e212;
                        local_1 = _e210;
                        local_4 = _e212;
                        if (_e214 < select(1u, 2u, _e201)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e218 = vec2<i32>(floor(_e199));
                            let _e220 = vec2<i32>(_e172.xy);
                            let _e223 = (_e220.x - 1i);
                            let _e227 = (_e220.y - 1i);
                            let _e229 = (_e218 + vec2<i32>(0i, 1i));
                            let _e234 = (_e218 + vec2<i32>(1i, 0i));
                            let _e239 = (_e218 + vec2<i32>(1i, 1i));
                            let _e246 = textureLoad(global_4, vec3<i32>(clamp(_e218.x, 0i, _e223), clamp(_e218.y, 0i, _e227), 0i).xy, 0i);
                            let _e249 = textureLoad(global_4, vec3<i32>(clamp(_e229.x, 0i, _e223), clamp(_e229.y, 0i, _e227), 0i).xy, 0i);
                            let _e252 = textureLoad(global_4, vec3<i32>(clamp(_e234.x, 0i, _e223), clamp(_e234.y, 0i, _e227), 0i).xy, 0i);
                            let _e255 = textureLoad(global_4, vec3<i32>(clamp(_e239.x, 0i, _e223), clamp(_e239.y, 0i, _e227), 0i).xy, 0i);
                            let _e257 = (_e199 - vec2<f32>(_e218));
                            let _e275 = mix((mix(_e246, _e252, vec4(_e257.x)) + ((_e249 - _e246) * _e257.y)), (mix(_e255, _e249, vec4((1f - _e257.x))) + ((_e252 - _e255) * (1f - _e257.y))), vec4(step(1f, (_e257.x + _e257.y))));
                            let _e276 = vec4((_e214 == 0u));
                            phi_3923_ = select(_e275, _e210, _e276);
                            phi_3925_ = select(_e212, _e275, _e276);
                            phi_3927_ = (_e214 + 1u);
                        }
                    }
                    if !(_e201) {
                        let _e627 = local_4;
                        phi_6579_ = _e627;
                    } else {
                        let _e284 = local;
                        let _e286 = local_1;
                        phi_6579_ = mix(_e284, _e286, vec4(fract(f32())));
                    }
                    let _e289 = phi_6579_;
                    phi_6594_ = _e289;
                    if ((_e176 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e289.x, _e289.y, _e289.z, select(0f, 1f, ((i32((round((_e289.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e306 = phi_6594_;
                    phi_6595_ = _e306;
                    break;
                }
            }
            let _e308 = phi_6595_;
            let _e309 = global_3.member[_e66].member_2;
            let _e310 = (_e309 + 1u);
            let _e314 = global_1.member[_e310].member_7;
            let _e318 = global_1.member[_e310].member_8;
            let _e322 = global_1.member[_e310].member_9;
            let _e326 = global_1.member[_e310].member_10;
            let _e327 = global_3.member[_e66].member_2;
            let _e328 = (_e327 + 1u);
            let _e332 = global_2.member[_e328].member;
            let _e336 = global_2.member[_e328].member_1;
            let _e340 = global_2.member[_e328].member_4;
            let _e344 = global_2.member[_e328].member_6;
            let _e346 = ((_e344 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e352 = ((select(_e139, _e107, vec2(_e346)) * 1f) * vec2<f32>(_e314, _e318));
                    phi_6695_ = _e352;
                    if !(_e346) {
                        phi_6695_ = (round((_e352 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e358 = phi_6695_;
                    phi_6708_ = _e358;
                    if ((_e344 & 32u) != 0u) {
                        phi_6708_ = (_e358 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e363 = phi_6708_;
                    let _e367 = fma(_e363, _e336, ((vec2<f32>(_e322, _e326) * _e332) * vec2<f32>(-0.25f, -0.25f)));
                    let _e369 = ((_e344 & 16u) != 0u);
                    if _e369 {
                        let _e370 = _e340.xy;
                        let _e372 = (_e370 / _e336);
                        let _e375 = textureSampleGrad(global_5, global_7, (_e367 / _e370), (_e69 / _e372), (_e70 / _e372));
                        phi_9496_ = _e375;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e378 = phi_6824_;
                        let _e380 = phi_6826_;
                        let _e382 = phi_6828_;
                        local_2 = _e380;
                        local_3 = _e378;
                        local_5 = _e380;
                        if (_e382 < select(1u, 2u, _e369)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e386 = vec2<i32>(floor(_e367));
                            let _e388 = vec2<i32>(_e340.xy);
                            let _e389 = (vec2<i32>(1i, 1i) * _e388);
                            let _e392 = (((_e386 % _e389) + _e389) % _e389);
                            let _e394 = (_e389 - vec2<i32>(1i, 1i));
                            let _e399 = (_e388.x - 1i);
                            let _e402 = (_e386 + vec2<i32>(0i, 1i));
                            let _e405 = (((_e402 % _e389) + _e389) % _e389);
                            let _e412 = (_e386 + vec2<i32>(1i, 0i));
                            let _e415 = (((_e412 % _e389) + _e389) % _e389);
                            let _e422 = (_e386 + vec2<i32>(1i, 1i));
                            let _e425 = (((_e422 % _e389) + _e389) % _e389);
                            let _e434 = textureLoad(global_5, vec3<i32>(clamp(_e386.x, 0i, _e399), select((_e394 - _e392), _e392, (_e392 < _e388)).y, 0i).xy, 0i);
                            let _e437 = textureLoad(global_5, vec3<i32>(clamp(_e402.x, 0i, _e399), select((_e394 - _e405), _e405, (_e405 < _e388)).y, 0i).xy, 0i);
                            let _e440 = textureLoad(global_5, vec3<i32>(clamp(_e412.x, 0i, _e399), select((_e394 - _e415), _e415, (_e415 < _e388)).y, 0i).xy, 0i);
                            let _e443 = textureLoad(global_5, vec3<i32>(clamp(_e422.x, 0i, _e399), select((_e394 - _e425), _e425, (_e425 < _e388)).y, 0i).xy, 0i);
                            let _e445 = (_e367 - vec2<f32>(_e386));
                            let _e463 = mix((mix(_e434, _e440, vec4(_e445.x)) + ((_e437 - _e434) * _e445.y)), (mix(_e443, _e437, vec4((1f - _e445.x))) + ((_e440 - _e443) * (1f - _e445.y))), vec4(step(1f, (_e445.x + _e445.y))));
                            let _e464 = vec4((_e382 == 0u));
                            phi_6824_ = select(_e463, _e378, _e464);
                            phi_6826_ = select(_e380, _e463, _e464);
                            phi_6828_ = (_e382 + 1u);
                        }
                    }
                    if !(_e369) {
                        let _e639 = local_5;
                        phi_9480_ = _e639;
                    } else {
                        let _e472 = local_2;
                        let _e474 = local_3;
                        phi_9480_ = mix(_e472, _e474, vec4(fract(f32())));
                    }
                    let _e477 = phi_9480_;
                    phi_9495_ = _e477;
                    if ((_e344 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e477.x, _e477.y, _e477.z, select(0f, 1f, ((i32((round((_e477.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e494 = phi_9495_;
                    phi_9496_ = _e494;
                    break;
                }
            }
            let _e496 = phi_9496_;
            let _e500 = global.member[_e74].member;
            let _e504 = global.member[_e74].member_3;
            let _e509 = global.member[_e74].member_1[0i];
            let _e511 = _e500.xyz;
            let _e515 = fma((_e496.xyz - _e511), vec3(_e509), _e308.xyz);
            let _e519 = fma((_e496.w - 1f), _e509, _e308.w);
            let _e521 = fma(2.0078433f, step(_e519, -0.50392157f), _e519);
            let _e523 = fma(-2.0078433f, step(1.5039216f, _e521), _e521);
            let _e526 = fma(2.0078433f, step(_e515.x, -1.0039216f), _e515.x);
            let _e531 = fma(2.0078433f, step(_e515.y, -1.0039216f), _e515.y);
            let _e536 = fma(2.0078433f, step(_e515.z, -1.0039216f), _e515.z);
            let _e540 = _e504.xyz;
            let _e543 = fma((_e511 - _e540), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e526), _e526), fma(-2.0078433f, step(1.0039216f, _e531), _e531), fma(-2.0078433f, step(1.0039216f, _e536), _e536), _e523).xyz, _e540);
            let _e545 = fma(_e523, _e500.w, 0f);
            let _e548 = fma(2.0078433f, step(_e543.x, -0.50392157f), _e543.x);
            let _e554 = fma(2.0078433f, step(_e543.y, -0.50392157f), _e543.y);
            let _e560 = fma(2.0078433f, step(_e543.z, -0.50392157f), _e543.z);
            let _e565 = fma(2.0078433f, step(_e545, -0.50392157f), _e545);
            let _e568 = clamp(fma(-2.0078433f, step(1.5039216f, _e565), _e565), 0f, 1f);
            let _e574 = global.member[_e74].member_5[3i];
            if (clamp(_e523, 0f, 1f) < _e574) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e576 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e548), _e548), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e554), _e554), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e560), _e560), 0f, 1f), _e568);
            let _e581 = vec4<f32>(_e576.x, _e576.y, _e576.z, _e568);
            let _e585 = global_3.member[_e66].member_4;
            phi_11533_ = _e581;
            if (_e585 > 0u) {
                let _e606 = (f32(((_e585 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e581, vec4<f32>((f32(((_e585 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e585 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e585 >> u32(8u)) & 255u)) * 0.003921569f), _e606), vec4(_e606));
            }
            let _e611 = phi_11533_;
            phi_11534_ = _e611;
            phi_11535_ = true;
            break;
        }
    }
    let _e613 = phi_11534_;
    let _e615 = phi_11535_;
    if !(_e615) {
        discard;
    }
    global_13 = _e613;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_9 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    function_();
    let _e9 = global_13;
    return _e9;
}
