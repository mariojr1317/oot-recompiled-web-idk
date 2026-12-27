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
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e65 = global_8;
    let _e66 = global_9;
    let _e67 = global_10;
    let _e68 = global_11;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e66);
            let _e72 = dpdy(_e66);
            let _e76 = global_3.member[_e68].member;
            if (_e65.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e81 = global_3.member[_e68].member_2;
            let _e85 = global_1.member[_e81].member_7;
            let _e89 = global_1.member[_e81].member_8;
            let _e93 = global_1.member[_e81].member_9;
            let _e97 = global_1.member[_e81].member_10;
            let _e98 = global_3.member[_e68].member_2;
            let _e102 = global_2.member[_e98].member;
            let _e106 = global_2.member[_e98].member_1;
            let _e110 = global_2.member[_e98].member_4;
            let _e114 = global_2.member[_e98].member_6;
            switch i32(0u) {
                default: {
                    let _e118 = (_e66 * 1f);
                    let _e120 = (_e118 * vec2<f32>(_e85, _e89));
                    phi_3800_ = _e120;
                    local_2 = _e118;
                    if !(((_e114 & 2u) != 0u)) {
                        phi_3800_ = (round((_e120 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e126 = phi_3800_;
                    phi_3806_ = _e126;
                    if ((_e114 & 32u) != 0u) {
                        phi_3806_ = (_e126 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e131 = phi_3806_;
                    let _e135 = fma(_e131, _e106, ((vec2<f32>(_e93, _e97) * _e102) * vec2<f32>(-0.25f, -0.25f)));
                    let _e137 = ((_e114 & 16u) != 0u);
                    if _e137 {
                        let _e138 = _e110.xy;
                        let _e140 = (_e138 / _e106);
                        let _e143 = textureSampleGrad(global_4, global_6, (_e135 / _e138), (_e71 / _e140), (_e72 / _e140));
                        phi_6595_ = _e143;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e146 = phi_3923_;
                        let _e148 = phi_3925_;
                        let _e150 = phi_3927_;
                        local = _e148;
                        local_1 = _e146;
                        local_5 = _e148;
                        if (_e150 < select(1u, 2u, _e137)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e154 = vec2<i32>(floor(_e135));
                            let _e156 = vec2<i32>(_e110.xy);
                            let _e157 = (vec2<i32>(2i, 1i) * _e156);
                            let _e160 = (((_e154 % _e157) + _e157) % _e157);
                            let _e162 = (_e157 - vec2<i32>(1i, 1i));
                            let _e164 = select((_e162 - _e160), _e160, (_e160 < _e156));
                            let _e168 = ((((_e154 + vec2<i32>(0i, 1i)) % _e157) + _e157) % _e157);
                            let _e171 = select((_e162 - _e168), _e168, (_e168 < _e156));
                            let _e175 = ((((_e154 + vec2<i32>(1i, 0i)) % _e157) + _e157) % _e157);
                            let _e178 = select((_e162 - _e175), _e175, (_e175 < _e156));
                            let _e182 = ((((_e154 + vec2<i32>(1i, 1i)) % _e157) + _e157) % _e157);
                            let _e185 = select((_e162 - _e182), _e182, (_e182 < _e156));
                            let _e190 = textureLoad(global_4, vec3<i32>(_e164.x, _e164.y, 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(_e171.x, _e171.y, 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(_e178.x, _e178.y, 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(_e185.x, _e185.y, 0i).xy, 0i);
                            let _e207 = (_e135 - vec2<f32>(_e154));
                            let _e225 = mix((mix(_e190, _e200, vec4(_e207.x)) + ((_e195 - _e190) * _e207.y)), (mix(_e205, _e195, vec4((1f - _e207.x))) + ((_e200 - _e205) * (1f - _e207.y))), vec4(step(1f, (_e207.x + _e207.y))));
                            let _e226 = vec4((_e150 == 0u));
                            phi_3923_ = select(_e225, _e146, _e226);
                            phi_3925_ = select(_e148, _e225, _e226);
                            phi_3927_ = (_e150 + 1u);
                        }
                    }
                    if !(_e137) {
                        let _e567 = local_5;
                        phi_6579_ = _e567;
                    } else {
                        let _e234 = local;
                        let _e236 = local_1;
                        phi_6579_ = mix(_e234, _e236, vec4(fract(f32())));
                    }
                    let _e239 = phi_6579_;
                    phi_6594_ = _e239;
                    if ((_e114 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e239.x, _e239.y, _e239.z, select(0f, 1f, ((i32((round((_e239.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e256 = phi_6594_;
                    phi_6595_ = _e256;
                    break;
                }
            }
            let _e258 = phi_6595_;
            let _e259 = global_3.member[_e68].member_2;
            let _e260 = (_e259 + 1u);
            let _e264 = global_1.member[_e260].member_7;
            let _e268 = global_1.member[_e260].member_8;
            let _e272 = global_1.member[_e260].member_9;
            let _e276 = global_1.member[_e260].member_10;
            let _e277 = global_3.member[_e68].member_2;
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
                        let _e324 = textureSampleGrad(global_5, global_7, (_e316 / _e319), (_e71 / _e321), (_e72 / _e321));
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
                            let _e338 = (vec2<i32>(2i, 1i) * _e337);
                            let _e341 = (((_e335 % _e338) + _e338) % _e338);
                            let _e343 = (_e338 - vec2<i32>(1i, 1i));
                            let _e345 = select((_e343 - _e341), _e341, (_e341 < _e337));
                            let _e349 = ((((_e335 + vec2<i32>(0i, 1i)) % _e338) + _e338) % _e338);
                            let _e352 = select((_e343 - _e349), _e349, (_e349 < _e337));
                            let _e356 = ((((_e335 + vec2<i32>(1i, 0i)) % _e338) + _e338) % _e338);
                            let _e359 = select((_e343 - _e356), _e356, (_e356 < _e337));
                            let _e363 = ((((_e335 + vec2<i32>(1i, 1i)) % _e338) + _e338) % _e338);
                            let _e366 = select((_e343 - _e363), _e363, (_e363 < _e337));
                            let _e371 = textureLoad(global_5, vec3<i32>(_e345.x, _e345.y, 0i).xy, 0i);
                            let _e376 = textureLoad(global_5, vec3<i32>(_e352.x, _e352.y, 0i).xy, 0i);
                            let _e381 = textureLoad(global_5, vec3<i32>(_e359.x, _e359.y, 0i).xy, 0i);
                            let _e386 = textureLoad(global_5, vec3<i32>(_e366.x, _e366.y, 0i).xy, 0i);
                            let _e388 = (_e316 - vec2<f32>(_e335));
                            let _e406 = mix((mix(_e371, _e381, vec4(_e388.x)) + ((_e376 - _e371) * _e388.y)), (mix(_e386, _e376, vec4((1f - _e388.x))) + ((_e381 - _e386) * (1f - _e388.y))), vec4(step(1f, (_e388.x + _e388.y))));
                            let _e407 = vec4((_e331 == 0u));
                            phi_6824_ = select(_e406, _e327, _e407);
                            phi_6826_ = select(_e329, _e406, _e407);
                            phi_6828_ = (_e331 + 1u);
                        }
                    }
                    if !(_e318) {
                        let _e580 = local_6;
                        phi_9480_ = _e580;
                    } else {
                        let _e415 = local_3;
                        let _e417 = local_4;
                        phi_9480_ = mix(_e415, _e417, vec4(fract(f32())));
                    }
                    let _e420 = phi_9480_;
                    phi_9495_ = _e420;
                    if ((_e294 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e420.x, _e420.y, _e420.z, select(0f, 1f, ((i32((round((_e420.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e437 = phi_9495_;
                    phi_9496_ = _e437;
                    break;
                }
            }
            let _e439 = phi_9496_;
            let _e443 = global.member[_e76].member_3;
            let _e445 = _e258.xyz;
            let _e449 = fma((_e439.xyz - _e445), vec3(_e443.w), _e445);
            let _e453 = fma((_e439.w - _e258.w), _e443.w, _e258.w);
            let _e455 = fma(2.0078433f, step(_e453, -0.50392157f), _e453);
            let _e460 = fma(2.0078433f, step(_e449.x, -0.50392157f), _e449.x);
            let _e465 = fma(2.0078433f, step(_e449.y, -0.50392157f), _e449.y);
            let _e470 = fma(2.0078433f, step(_e449.z, -0.50392157f), _e449.z);
            let _e476 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e460), _e460), fma(-2.0078433f, step(1.5039216f, _e465), _e465), fma(-2.0078433f, step(1.5039216f, _e470), _e470), fma(-2.0078433f, step(1.5039216f, _e455), _e455)).xyz, _e67.xyz, vec3<f32>(0f, 0f, 0f));
            let _e479 = fma(2.0078433f, step(_e476.x, -0.50392157f), _e476.x);
            let _e485 = fma(2.0078433f, step(_e476.y, -0.50392157f), _e476.y);
            let _e491 = fma(2.0078433f, step(_e476.z, -0.50392157f), _e476.z);
            let _e499 = global.member[_e76].member_4;
            let _e510 = ((((_e499.xyz * _e67.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e479), _e479), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e485), _e485), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), f32()).xyz * (1f - _e67.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e514 = vec4<f32>(_e510.x, _e510.y, _e510.z, 1f);
            let _e520 = vec4<f32>(_e514.x, _e514.y, _e514.z, min(0.03137255f, 0.02745098f));
            let _e524 = global_3.member[_e68].member_4;
            phi_11528_ = _e520;
            if (_e524 > 0u) {
                let _e545 = (f32(((_e524 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e520, vec4<f32>((f32(((_e524 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e524 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e524 >> u32(8u)) & 255u)) * 0.003921569f), _e545), vec4(_e545));
            }
            let _e550 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e550;
            phi_11531_ = true;
            break;
        }
    }
    let _e552 = phi_11529_;
    let _e554 = phi_11530_;
    let _e556 = phi_11531_;
    if !(_e556) {
        discard;
    }
    global_12 = _e554;
    global_13 = _e552;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e10 = global_12;
    let _e11 = global_13;
    return FragmentOutput(_e10, _e11);
}
