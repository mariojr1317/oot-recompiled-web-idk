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

    let _e58 = global_8;
    let _e59 = global_9;
    let _e60 = global_11;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e59);
            let _e64 = dpdy(_e59);
            let _e68 = global_3.member[_e60].member;
            if (_e58.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e73 = global_3.member[_e60].member_2;
            let _e77 = global_1.member[_e73].member_7;
            let _e81 = global_1.member[_e73].member_8;
            let _e85 = global_1.member[_e73].member_9;
            let _e89 = global_1.member[_e73].member_10;
            let _e90 = global_3.member[_e60].member_2;
            let _e94 = global_2.member[_e90].member;
            let _e98 = global_2.member[_e90].member_1;
            let _e102 = global_2.member[_e90].member_4;
            let _e106 = global_2.member[_e90].member_6;
            switch i32(0u) {
                default: {
                    let _e110 = (_e59 * 1f);
                    let _e112 = (_e110 * vec2<f32>(_e77, _e81));
                    phi_3800_ = _e112;
                    local_2 = _e110;
                    if !(((_e106 & 2u) != 0u)) {
                        phi_3800_ = (round((_e112 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e118 = phi_3800_;
                    phi_3806_ = _e118;
                    if ((_e106 & 32u) != 0u) {
                        phi_3806_ = (_e118 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e123 = phi_3806_;
                    let _e127 = fma(_e123, _e98, ((vec2<f32>(_e85, _e89) * _e94) * vec2<f32>(-0.25f, -0.25f)));
                    let _e129 = ((_e106 & 16u) != 0u);
                    if _e129 {
                        let _e130 = _e102.xy;
                        let _e132 = (_e130 / _e98);
                        let _e135 = textureSampleGrad(global_4, global_6, (_e127 / _e130), (_e63 / _e132), (_e64 / _e132));
                        phi_6595_ = _e135;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e138 = phi_3923_;
                        let _e140 = phi_3925_;
                        let _e142 = phi_3927_;
                        local = _e140;
                        local_1 = _e138;
                        local_5 = _e140;
                        if (_e142 < select(1u, 2u, _e129)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e146 = vec2<i32>(floor(_e127));
                            let _e148 = vec2<i32>(_e102.xy);
                            let _e149 = (vec2<i32>(1i, 1i) * _e148);
                            let _e152 = (((_e146 % _e149) + _e149) % _e149);
                            let _e154 = (_e149 - vec2<i32>(1i, 1i));
                            let _e160 = (_e148.y - 1i);
                            let _e162 = (_e146 + vec2<i32>(0i, 1i));
                            let _e165 = (((_e162 % _e149) + _e149) % _e149);
                            let _e172 = (_e146 + vec2<i32>(1i, 0i));
                            let _e175 = (((_e172 % _e149) + _e149) % _e149);
                            let _e182 = (_e146 + vec2<i32>(1i, 1i));
                            let _e185 = (((_e182 % _e149) + _e149) % _e149);
                            let _e194 = textureLoad(global_4, vec3<i32>(select((_e154 - _e152), _e152, (_e152 < _e148)).x, clamp(_e146.y, 0i, _e160), 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(select((_e154 - _e165), _e165, (_e165 < _e148)).x, clamp(_e162.y, 0i, _e160), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e154 - _e175), _e175, (_e175 < _e148)).x, clamp(_e172.y, 0i, _e160), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e154 - _e185), _e185, (_e185 < _e148)).x, clamp(_e182.y, 0i, _e160), 0i).xy, 0i);
                            let _e205 = (_e127 - vec2<f32>(_e146));
                            let _e223 = mix((mix(_e194, _e200, vec4(_e205.x)) + ((_e197 - _e194) * _e205.y)), (mix(_e203, _e197, vec4((1f - _e205.x))) + ((_e200 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e223, _e138, _e224);
                            phi_3925_ = select(_e140, _e223, _e224);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e562 = local_5;
                        phi_6579_ = _e562;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6594_ = _e237;
                    if ((_e106 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e237.x, _e237.y, _e237.z, select(0f, 1f, ((i32((round((_e237.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e254 = phi_6594_;
                    phi_6595_ = _e254;
                    break;
                }
            }
            let _e256 = phi_6595_;
            let _e257 = global_3.member[_e60].member_2;
            let _e258 = (_e257 + 1u);
            let _e262 = global_1.member[_e258].member_7;
            let _e266 = global_1.member[_e258].member_8;
            let _e270 = global_1.member[_e258].member_9;
            let _e274 = global_1.member[_e258].member_10;
            let _e275 = global_3.member[_e60].member_2;
            let _e276 = (_e275 + 1u);
            let _e280 = global_2.member[_e276].member;
            let _e284 = global_2.member[_e276].member_1;
            let _e288 = global_2.member[_e276].member_4;
            let _e292 = global_2.member[_e276].member_6;
            switch i32(0u) {
                default: {
                    let _e298 = local_2;
                    let _e299 = (_e298 * vec2<f32>(_e262, _e266));
                    phi_6695_ = _e299;
                    if !(((_e292 & 2u) != 0u)) {
                        phi_6695_ = (round((_e299 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e305 = phi_6695_;
                    phi_6708_ = _e305;
                    if ((_e292 & 32u) != 0u) {
                        phi_6708_ = (_e305 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e310 = phi_6708_;
                    let _e314 = fma(_e310, _e284, ((vec2<f32>(_e270, _e274) * _e280) * vec2<f32>(-0.25f, -0.25f)));
                    let _e316 = ((_e292 & 16u) != 0u);
                    if _e316 {
                        let _e317 = _e288.xy;
                        let _e319 = (_e317 / _e284);
                        let _e322 = textureSampleGrad(global_5, global_7, (_e314 / _e317), (_e63 / _e319), (_e64 / _e319));
                        phi_9496_ = _e322;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e325 = phi_6824_;
                        let _e327 = phi_6826_;
                        let _e329 = phi_6828_;
                        local_3 = _e327;
                        local_4 = _e325;
                        local_6 = _e327;
                        if (_e329 < select(1u, 2u, _e316)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e333 = vec2<i32>(floor(_e314));
                            let _e335 = vec2<i32>(_e288.xy);
                            let _e336 = (vec2<i32>(1i, 1i) * _e335);
                            let _e339 = (((_e333 % _e336) + _e336) % _e336);
                            let _e341 = (_e336 - vec2<i32>(1i, 1i));
                            let _e347 = (_e335.y - 1i);
                            let _e349 = (_e333 + vec2<i32>(0i, 1i));
                            let _e352 = (((_e349 % _e336) + _e336) % _e336);
                            let _e359 = (_e333 + vec2<i32>(1i, 0i));
                            let _e362 = (((_e359 % _e336) + _e336) % _e336);
                            let _e369 = (_e333 + vec2<i32>(1i, 1i));
                            let _e372 = (((_e369 % _e336) + _e336) % _e336);
                            let _e381 = textureLoad(global_5, vec3<i32>(select((_e341 - _e339), _e339, (_e339 < _e335)).x, clamp(_e333.y, 0i, _e347), 0i).xy, 0i);
                            let _e384 = textureLoad(global_5, vec3<i32>(select((_e341 - _e352), _e352, (_e352 < _e335)).x, clamp(_e349.y, 0i, _e347), 0i).xy, 0i);
                            let _e387 = textureLoad(global_5, vec3<i32>(select((_e341 - _e362), _e362, (_e362 < _e335)).x, clamp(_e359.y, 0i, _e347), 0i).xy, 0i);
                            let _e390 = textureLoad(global_5, vec3<i32>(select((_e341 - _e372), _e372, (_e372 < _e335)).x, clamp(_e369.y, 0i, _e347), 0i).xy, 0i);
                            let _e392 = (_e314 - vec2<f32>(_e333));
                            let _e410 = mix((mix(_e381, _e387, vec4(_e392.x)) + ((_e384 - _e381) * _e392.y)), (mix(_e390, _e384, vec4((1f - _e392.x))) + ((_e387 - _e390) * (1f - _e392.y))), vec4(step(1f, (_e392.x + _e392.y))));
                            let _e411 = vec4((_e329 == 0u));
                            phi_6824_ = select(_e410, _e325, _e411);
                            phi_6826_ = select(_e327, _e410, _e411);
                            phi_6828_ = (_e329 + 1u);
                        }
                    }
                    if !(_e316) {
                        let _e575 = local_6;
                        phi_9480_ = _e575;
                    } else {
                        let _e419 = local_3;
                        let _e421 = local_4;
                        phi_9480_ = mix(_e419, _e421, vec4(fract(f32())));
                    }
                    let _e424 = phi_9480_;
                    phi_9495_ = _e424;
                    if ((_e292 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e424.x, _e424.y, _e424.z, select(0f, 1f, ((i32((round((_e424.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e441 = phi_9495_;
                    phi_9496_ = _e441;
                    break;
                }
            }
            let _e443 = phi_9496_;
            let _e447 = global.member[_e68].member;
            let _e451 = global.member[_e68].member_3;
            let _e453 = _e256.xyz;
            let _e457 = fma((_e443.xyz - _e453), vec3(_e451.w), _e453);
            let _e461 = fma((_e443.w - 1f), _e451.w, _e256.w);
            let _e463 = fma(2.0078433f, step(_e461, -0.50392157f), _e461);
            let _e465 = fma(-2.0078433f, step(1.5039216f, _e463), _e463);
            let _e468 = fma(2.0078433f, step(_e457.x, -1.0039216f), _e457.x);
            let _e473 = fma(2.0078433f, step(_e457.y, -1.0039216f), _e457.y);
            let _e478 = fma(2.0078433f, step(_e457.z, -1.0039216f), _e457.z);
            let _e483 = _e451.xyz;
            let _e486 = fma((_e447.xyz - _e483), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e468), _e468), fma(-2.0078433f, step(1.0039216f, _e473), _e473), fma(-2.0078433f, step(1.0039216f, _e478), _e478), _e465).xyz, _e483);
            let _e488 = fma(_e465, _e447.w, 0f);
            let _e491 = fma(2.0078433f, step(_e486.x, -0.50392157f), _e486.x);
            let _e497 = fma(2.0078433f, step(_e486.y, -0.50392157f), _e486.y);
            let _e503 = fma(2.0078433f, step(_e486.z, -0.50392157f), _e486.z);
            let _e508 = fma(2.0078433f, step(_e488, -0.50392157f), _e488);
            let _e511 = clamp(fma(-2.0078433f, step(1.5039216f, _e508), _e508), 0f, 1f);
            let _e512 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e503), _e503), 0f, 1f), _e511);
            let _e517 = vec4<f32>(_e512.x, _e512.y, _e512.z, _e511);
            let _e521 = global_3.member[_e60].member_4;
            phi_11533_ = _e517;
            if (_e521 > 0u) {
                let _e542 = (f32(((_e521 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e517, vec4<f32>((f32(((_e521 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e521 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e521 >> u32(8u)) & 255u)) * 0.003921569f), _e542), vec4(_e542));
            }
            let _e547 = phi_11533_;
            phi_11534_ = _e547;
            phi_11535_ = true;
            break;
        }
    }
    let _e549 = phi_11534_;
    let _e551 = phi_11535_;
    if !(_e551) {
        discard;
    }
    global_12 = _e549;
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
