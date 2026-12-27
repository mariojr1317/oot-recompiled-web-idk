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
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;

fn function_() {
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
    var local_2: vec2<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e59 = global_8;
    let _e60 = global_9;
    let _e61 = global_11;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e60);
            let _e65 = dpdy(_e60);
            let _e69 = global_3.member[_e61].member;
            if (_e59.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e74 = global_3.member[_e61].member_2;
            let _e78 = global_1.member[_e74].member_7;
            let _e82 = global_1.member[_e74].member_8;
            let _e86 = global_1.member[_e74].member_9;
            let _e90 = global_1.member[_e74].member_10;
            let _e91 = global_3.member[_e61].member_2;
            let _e95 = global_2.member[_e91].member;
            let _e99 = global_2.member[_e91].member_1;
            let _e103 = global_2.member[_e91].member_4;
            let _e107 = global_2.member[_e91].member_6;
            switch i32(0u) {
                default: {
                    let _e111 = (_e60 * 1f);
                    let _e113 = (_e111 * vec2<f32>(_e78, _e82));
                    phi_3800_ = _e113;
                    local_2 = _e111;
                    if !(((_e107 & 2u) != 0u)) {
                        phi_3800_ = (round((_e113 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e119 = phi_3800_;
                    phi_3806_ = _e119;
                    if ((_e107 & 32u) != 0u) {
                        phi_3806_ = (_e119 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e124 = phi_3806_;
                    let _e128 = fma(_e124, _e99, ((vec2<f32>(_e86, _e90) * _e95) * vec2<f32>(-0.25f, -0.25f)));
                    let _e130 = ((_e107 & 16u) != 0u);
                    if _e130 {
                        let _e131 = _e103.xy;
                        let _e133 = (_e131 / _e99);
                        let _e136 = textureSampleGrad(global_4, global_6, (_e128 / _e131), (_e64 / _e133), (_e65 / _e133));
                        phi_6595_ = _e136;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e139 = phi_3923_;
                        let _e141 = phi_3925_;
                        let _e143 = phi_3927_;
                        local = _e141;
                        local_1 = _e139;
                        local_5 = _e141;
                        if (_e143 < select(1u, 2u, _e130)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e147 = vec2<i32>(floor(_e128));
                            let _e149 = vec2<i32>(_e103.xy);
                            let _e152 = (_e149.x - 1i);
                            let _e156 = (_e149.y - 1i);
                            let _e158 = (_e147 + vec2<i32>(0i, 1i));
                            let _e163 = (_e147 + vec2<i32>(1i, 0i));
                            let _e168 = (_e147 + vec2<i32>(1i, 1i));
                            let _e175 = textureLoad(global_4, vec3<i32>(clamp(_e147.x, 0i, _e152), clamp(_e147.y, 0i, _e156), 0i).xy, 0i);
                            let _e178 = textureLoad(global_4, vec3<i32>(clamp(_e158.x, 0i, _e152), clamp(_e158.y, 0i, _e156), 0i).xy, 0i);
                            let _e181 = textureLoad(global_4, vec3<i32>(clamp(_e163.x, 0i, _e152), clamp(_e163.y, 0i, _e156), 0i).xy, 0i);
                            let _e184 = textureLoad(global_4, vec3<i32>(clamp(_e168.x, 0i, _e152), clamp(_e168.y, 0i, _e156), 0i).xy, 0i);
                            let _e186 = (_e128 - vec2<f32>(_e147));
                            let _e204 = mix((mix(_e175, _e181, vec4(_e186.x)) + ((_e178 - _e175) * _e186.y)), (mix(_e184, _e178, vec4((1f - _e186.x))) + ((_e181 - _e184) * (1f - _e186.y))), vec4(step(1f, (_e186.x + _e186.y))));
                            let _e205 = vec4((_e143 == 0u));
                            phi_3923_ = select(_e204, _e139, _e205);
                            phi_3925_ = select(_e141, _e204, _e205);
                            phi_3927_ = (_e143 + 1u);
                        }
                    }
                    if !(_e130) {
                        let _e502 = local_5;
                        phi_6579_ = _e502;
                    } else {
                        let _e213 = local;
                        let _e215 = local_1;
                        phi_6579_ = mix(_e213, _e215, vec4(fract(f32())));
                    }
                    let _e218 = phi_6579_;
                    phi_6594_ = _e218;
                    if ((_e107 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e218.x, _e218.y, _e218.z, select(0f, 1f, ((i32((round((_e218.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e235 = phi_6594_;
                    phi_6595_ = _e235;
                    break;
                }
            }
            let _e237 = phi_6595_;
            let _e238 = global_3.member[_e61].member_2;
            let _e239 = (_e238 + 1u);
            let _e243 = global_1.member[_e239].member_7;
            let _e247 = global_1.member[_e239].member_8;
            let _e251 = global_1.member[_e239].member_9;
            let _e255 = global_1.member[_e239].member_10;
            let _e256 = global_3.member[_e61].member_2;
            let _e257 = (_e256 + 1u);
            let _e261 = global_2.member[_e257].member;
            let _e265 = global_2.member[_e257].member_1;
            let _e269 = global_2.member[_e257].member_4;
            let _e273 = global_2.member[_e257].member_6;
            switch i32(0u) {
                default: {
                    let _e279 = local_2;
                    let _e280 = (_e279 * vec2<f32>(_e243, _e247));
                    phi_6695_ = _e280;
                    if !(((_e273 & 2u) != 0u)) {
                        phi_6695_ = (round((_e280 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e286 = phi_6695_;
                    phi_6708_ = _e286;
                    if ((_e273 & 32u) != 0u) {
                        phi_6708_ = (_e286 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e291 = phi_6708_;
                    let _e295 = fma(_e291, _e265, ((vec2<f32>(_e251, _e255) * _e261) * vec2<f32>(-0.25f, -0.25f)));
                    let _e297 = ((_e273 & 16u) != 0u);
                    if _e297 {
                        let _e298 = _e269.xy;
                        let _e300 = (_e298 / _e265);
                        let _e303 = textureSampleGrad(global_5, global_7, (_e295 / _e298), (_e64 / _e300), (_e65 / _e300));
                        phi_9496_ = _e303;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e306 = phi_6824_;
                        let _e308 = phi_6826_;
                        let _e310 = phi_6828_;
                        local_3 = _e308;
                        local_4 = _e306;
                        local_6 = _e308;
                        if (_e310 < select(1u, 2u, _e297)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e314 = vec2<i32>(floor(_e295));
                            let _e316 = vec2<i32>(_e269.xy);
                            let _e319 = (_e316.x - 1i);
                            let _e323 = (_e316.y - 1i);
                            let _e325 = (_e314 + vec2<i32>(0i, 1i));
                            let _e330 = (_e314 + vec2<i32>(1i, 0i));
                            let _e335 = (_e314 + vec2<i32>(1i, 1i));
                            let _e342 = textureLoad(global_5, vec3<i32>(clamp(_e314.x, 0i, _e319), clamp(_e314.y, 0i, _e323), 0i).xy, 0i);
                            let _e345 = textureLoad(global_5, vec3<i32>(clamp(_e325.x, 0i, _e319), clamp(_e325.y, 0i, _e323), 0i).xy, 0i);
                            let _e348 = textureLoad(global_5, vec3<i32>(clamp(_e330.x, 0i, _e319), clamp(_e330.y, 0i, _e323), 0i).xy, 0i);
                            let _e351 = textureLoad(global_5, vec3<i32>(clamp(_e335.x, 0i, _e319), clamp(_e335.y, 0i, _e323), 0i).xy, 0i);
                            let _e353 = (_e295 - vec2<f32>(_e314));
                            let _e371 = mix((mix(_e342, _e348, vec4(_e353.x)) + ((_e345 - _e342) * _e353.y)), (mix(_e351, _e345, vec4((1f - _e353.x))) + ((_e348 - _e351) * (1f - _e353.y))), vec4(step(1f, (_e353.x + _e353.y))));
                            let _e372 = vec4((_e310 == 0u));
                            phi_6824_ = select(_e371, _e306, _e372);
                            phi_6826_ = select(_e308, _e371, _e372);
                            phi_6828_ = (_e310 + 1u);
                        }
                    }
                    if !(_e297) {
                        let _e515 = local_6;
                        phi_9480_ = _e515;
                    } else {
                        let _e380 = local_3;
                        let _e382 = local_4;
                        phi_9480_ = mix(_e380, _e382, vec4(fract(f32())));
                    }
                    let _e385 = phi_9480_;
                    phi_9495_ = _e385;
                    if ((_e273 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e385.x, _e385.y, _e385.z, select(0f, 1f, ((i32((round((_e385.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e402 = phi_9495_;
                    phi_9496_ = _e402;
                    break;
                }
            }
            let _e404 = phi_9496_;
            let _e408 = global.member[_e69].member;
            let _e410 = _e237.xyz;
            let _e414 = fma((_e404.xyz - _e410), vec3(_e408.w), _e410);
            let _e417 = fma(2.0078433f, step(_e414.x, -0.50392157f), _e414.x);
            let _e422 = fma(2.0078433f, step(_e414.y, -0.50392157f), _e414.y);
            let _e427 = fma(2.0078433f, step(_e414.z, -0.50392157f), _e414.z);
            let _e432 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e417), _e417), fma(-2.0078433f, step(1.5039216f, _e422), _e422), fma(-2.0078433f, step(1.5039216f, _e427), _e427), f32()).xyz);
            let _e435 = fma(2.0078433f, step(_e432.x, -0.50392157f), _e432.x);
            let _e441 = fma(2.0078433f, step(_e432.y, -0.50392157f), _e432.y);
            let _e447 = fma(2.0078433f, step(_e432.z, -0.50392157f), _e432.z);
            let _e451 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e435), _e435), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e441), _e441), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e447), _e447), 0f, 1f), 1f);
            let _e457 = vec4<f32>(_e451.x, _e451.y, _e451.z, min(0.03137255f, 0.02745098f));
            let _e461 = global_3.member[_e61].member_4;
            phi_11533_ = _e457;
            if (_e461 > 0u) {
                let _e482 = (f32(((_e461 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e457, vec4<f32>((f32(((_e461 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e461 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e461 >> u32(8u)) & 255u)) * 0.003921569f), _e482), vec4(_e482));
            }
            let _e487 = phi_11533_;
            phi_11534_ = _e487;
            phi_11535_ = true;
            break;
        }
    }
    let _e489 = phi_11534_;
    let _e491 = phi_11535_;
    if !(_e491) {
        discard;
    }
    global_12 = _e489;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e9 = global_12;
    return _e9;
}
