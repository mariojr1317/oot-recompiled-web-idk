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
    let _e61 = global_10;
    let _e62 = global_11;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e60);
            let _e66 = dpdy(_e60);
            let _e70 = global_3.member[_e62].member;
            if (_e59.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_2;
            let _e79 = global_1.member[_e75].member_7;
            let _e83 = global_1.member[_e75].member_8;
            let _e87 = global_1.member[_e75].member_9;
            let _e91 = global_1.member[_e75].member_10;
            let _e92 = global_3.member[_e62].member_2;
            let _e96 = global_2.member[_e92].member;
            let _e100 = global_2.member[_e92].member_1;
            let _e104 = global_2.member[_e92].member_4;
            let _e108 = global_2.member[_e92].member_6;
            switch i32(0u) {
                default: {
                    let _e112 = (_e60 * 1f);
                    let _e114 = (_e112 * vec2<f32>(_e79, _e83));
                    phi_3800_ = _e114;
                    local_2 = _e112;
                    if !(((_e108 & 2u) != 0u)) {
                        phi_3800_ = (round((_e114 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e120 = phi_3800_;
                    phi_3806_ = _e120;
                    if ((_e108 & 32u) != 0u) {
                        phi_3806_ = (_e120 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e125 = phi_3806_;
                    let _e129 = fma(_e125, _e100, ((vec2<f32>(_e87, _e91) * _e96) * vec2<f32>(-0.25f, -0.25f)));
                    let _e131 = ((_e108 & 16u) != 0u);
                    if _e131 {
                        let _e132 = _e104.xy;
                        let _e134 = (_e132 / _e100);
                        let _e137 = textureSampleGrad(global_4, global_6, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
                        phi_6595_ = _e137;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e140 = phi_3923_;
                        let _e142 = phi_3925_;
                        let _e144 = phi_3927_;
                        local = _e142;
                        local_1 = _e140;
                        local_5 = _e142;
                        if (_e144 < select(1u, 2u, _e131)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e148 = vec2<i32>(floor(_e129));
                            let _e150 = vec2<i32>(_e104.xy);
                            let _e151 = (vec2<i32>(1i, 1i) * _e150);
                            let _e154 = (((_e148 % _e151) + _e151) % _e151);
                            let _e156 = (_e151 - vec2<i32>(1i, 1i));
                            let _e161 = (_e150.x - 1i);
                            let _e164 = (_e148 + vec2<i32>(0i, 1i));
                            let _e167 = (((_e164 % _e151) + _e151) % _e151);
                            let _e174 = (_e148 + vec2<i32>(1i, 0i));
                            let _e177 = (((_e174 % _e151) + _e151) % _e151);
                            let _e184 = (_e148 + vec2<i32>(1i, 1i));
                            let _e187 = (((_e184 % _e151) + _e151) % _e151);
                            let _e196 = textureLoad(global_4, vec3<i32>(clamp(_e148.x, 0i, _e161), select((_e156 - _e154), _e154, (_e154 < _e150)).y, 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e161), select((_e156 - _e167), _e167, (_e167 < _e150)).y, 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(clamp(_e174.x, 0i, _e161), select((_e156 - _e177), _e177, (_e177 < _e150)).y, 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(clamp(_e184.x, 0i, _e161), select((_e156 - _e187), _e187, (_e187 < _e150)).y, 0i).xy, 0i);
                            let _e207 = (_e129 - vec2<f32>(_e148));
                            let _e225 = mix((mix(_e196, _e202, vec4(_e207.x)) + ((_e199 - _e196) * _e207.y)), (mix(_e205, _e199, vec4((1f - _e207.x))) + ((_e202 - _e205) * (1f - _e207.y))), vec4(step(1f, (_e207.x + _e207.y))));
                            let _e226 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e225, _e140, _e226);
                            phi_3925_ = select(_e142, _e225, _e226);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e581 = local_5;
                        phi_6579_ = _e581;
                    } else {
                        let _e234 = local;
                        let _e236 = local_1;
                        phi_6579_ = mix(_e234, _e236, vec4(fract(f32())));
                    }
                    let _e239 = phi_6579_;
                    phi_6594_ = _e239;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e239.x, _e239.y, _e239.z, select(0f, 1f, ((i32((round((_e239.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e256 = phi_6594_;
                    phi_6595_ = _e256;
                    break;
                }
            }
            let _e258 = phi_6595_;
            let _e259 = global_3.member[_e62].member_2;
            let _e260 = (_e259 + 1u);
            let _e264 = global_1.member[_e260].member_7;
            let _e268 = global_1.member[_e260].member_8;
            let _e272 = global_1.member[_e260].member_9;
            let _e276 = global_1.member[_e260].member_10;
            let _e277 = global_3.member[_e62].member_2;
            let _e278 = (_e277 + 1u);
            let _e282 = global_2.member[_e278].member;
            let _e286 = global_2.member[_e278].member_1;
            let _e290 = global_2.member[_e278].member_4;
            let _e294 = global_2.member[_e278].member_6;
            switch i32(0u) {
                default: {
                    let _e300 = local_2;
                    let _e301 = (_e300 * vec2<f32>(_e264, _e268));
                    phi_6695_ = _e301;
                    if !(((_e294 & 2u) != 0u)) {
                        phi_6695_ = (round((_e301 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e307 = phi_6695_;
                    phi_6708_ = _e307;
                    if ((_e294 & 32u) != 0u) {
                        phi_6708_ = (_e307 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e312 = phi_6708_;
                    let _e316 = fma(_e312, _e286, ((vec2<f32>(_e272, _e276) * _e282) * vec2<f32>(-0.25f, -0.25f)));
                    let _e318 = ((_e294 & 16u) != 0u);
                    if _e318 {
                        let _e319 = _e290.xy;
                        let _e321 = (_e319 / _e286);
                        let _e324 = textureSampleGrad(global_5, global_7, (_e316 / _e319), (_e65 / _e321), (_e66 / _e321));
                        phi_9496_ = _e324;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e327 = phi_6824_;
                        let _e329 = phi_6826_;
                        let _e331 = phi_6828_;
                        local_3 = _e329;
                        local_4 = _e327;
                        local_6 = _e329;
                        if (_e331 < select(1u, 2u, _e318)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e335 = vec2<i32>(floor(_e316));
                            let _e337 = vec2<i32>(_e290.xy);
                            let _e338 = (vec2<i32>(1i, 1i) * _e337);
                            let _e341 = (((_e335 % _e338) + _e338) % _e338);
                            let _e343 = (_e338 - vec2<i32>(1i, 1i));
                            let _e348 = (_e337.x - 1i);
                            let _e351 = (_e335 + vec2<i32>(0i, 1i));
                            let _e354 = (((_e351 % _e338) + _e338) % _e338);
                            let _e361 = (_e335 + vec2<i32>(1i, 0i));
                            let _e364 = (((_e361 % _e338) + _e338) % _e338);
                            let _e371 = (_e335 + vec2<i32>(1i, 1i));
                            let _e374 = (((_e371 % _e338) + _e338) % _e338);
                            let _e383 = textureLoad(global_5, vec3<i32>(clamp(_e335.x, 0i, _e348), select((_e343 - _e341), _e341, (_e341 < _e337)).y, 0i).xy, 0i);
                            let _e386 = textureLoad(global_5, vec3<i32>(clamp(_e351.x, 0i, _e348), select((_e343 - _e354), _e354, (_e354 < _e337)).y, 0i).xy, 0i);
                            let _e389 = textureLoad(global_5, vec3<i32>(clamp(_e361.x, 0i, _e348), select((_e343 - _e364), _e364, (_e364 < _e337)).y, 0i).xy, 0i);
                            let _e392 = textureLoad(global_5, vec3<i32>(clamp(_e371.x, 0i, _e348), select((_e343 - _e374), _e374, (_e374 < _e337)).y, 0i).xy, 0i);
                            let _e394 = (_e316 - vec2<f32>(_e335));
                            let _e412 = mix((mix(_e383, _e389, vec4(_e394.x)) + ((_e386 - _e383) * _e394.y)), (mix(_e392, _e386, vec4((1f - _e394.x))) + ((_e389 - _e392) * (1f - _e394.y))), vec4(step(1f, (_e394.x + _e394.y))));
                            let _e413 = vec4((_e331 == 0u));
                            phi_6824_ = select(_e412, _e327, _e413);
                            phi_6826_ = select(_e329, _e412, _e413);
                            phi_6828_ = (_e331 + 1u);
                        }
                    }
                    if !(_e318) {
                        let _e594 = local_6;
                        phi_9480_ = _e594;
                    } else {
                        let _e421 = local_3;
                        let _e423 = local_4;
                        phi_9480_ = mix(_e421, _e423, vec4(fract(f32())));
                    }
                    let _e426 = phi_9480_;
                    phi_9495_ = _e426;
                    if ((_e294 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e426.x, _e426.y, _e426.z, select(0f, 1f, ((i32((round((_e426.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e443 = phi_9495_;
                    phi_9496_ = _e443;
                    break;
                }
            }
            let _e445 = phi_9496_;
            let _e449 = global.member[_e70].member_3;
            let _e454 = global.member[_e70].member_1[0i];
            let _e456 = _e258.xyz;
            let _e460 = fma((_e445.xyz - _e456), vec3(_e449.w), _e456);
            let _e464 = fma((_e445.w - _e258.w), _e449.w, _e258.w);
            let _e466 = fma(2.0078433f, step(_e464, -0.50392157f), _e464);
            let _e468 = fma(-2.0078433f, step(1.5039216f, _e466), _e466);
            let _e471 = fma(2.0078433f, step(_e460.x, -0.50392157f), _e460.x);
            let _e476 = fma(2.0078433f, step(_e460.y, -0.50392157f), _e460.y);
            let _e481 = fma(2.0078433f, step(_e460.z, -0.50392157f), _e460.z);
            let _e487 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e471), _e471), fma(-2.0078433f, step(1.5039216f, _e476), _e476), fma(-2.0078433f, step(1.5039216f, _e481), _e481), _e468).xyz, _e61.xyz, vec3<f32>(0f, 0f, 0f));
            let _e488 = fma(_e258.w, _e454, _e468);
            let _e491 = fma(2.0078433f, step(_e487.x, -0.50392157f), _e487.x);
            let _e497 = fma(2.0078433f, step(_e487.y, -0.50392157f), _e487.y);
            let _e503 = fma(2.0078433f, step(_e487.z, -0.50392157f), _e487.z);
            let _e508 = fma(2.0078433f, step(_e488, -0.50392157f), _e488);
            let _e512 = clamp(fma(-2.0078433f, step(1.5039216f, _e508), _e508), 0f, 1f);
            let _e516 = global.member[_e70].member_4;
            let _e527 = ((((_e516.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e503), _e503), 0f, 1f), _e508).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e531 = vec4<f32>(_e527.x, _e527.y, _e527.z, _e512);
            let _e536 = vec4<f32>(_e531.x, _e531.y, _e531.z, _e512);
            let _e540 = global_3.member[_e62].member_4;
            phi_11533_ = _e536;
            if (_e540 > 0u) {
                let _e561 = (f32(((_e540 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e536, vec4<f32>((f32(((_e540 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e540 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e540 >> u32(8u)) & 255u)) * 0.003921569f), _e561), vec4(_e561));
            }
            let _e566 = phi_11533_;
            phi_11534_ = _e566;
            phi_11535_ = true;
            break;
        }
    }
    let _e568 = phi_11534_;
    let _e570 = phi_11535_;
    if !(_e570) {
        discard;
    }
    global_12 = _e568;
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
