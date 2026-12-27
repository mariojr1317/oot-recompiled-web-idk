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
var<private> global_11: vec4<f32>;
var<private> global_12: u32;
var<private> global_13: vec4<f32>;

fn function_() {
    var phi_3805_: vec2<f32>;
    var phi_3811_: vec2<f32>;
    var phi_3928_: vec4<f32>;
    var phi_3930_: vec4<f32>;
    var phi_3932_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6584_: vec4<f32>;
    var phi_6599_: vec4<f32>;
    var phi_6600_: vec4<f32>;
    var local_2: vec2<f32>;
    var phi_6700_: vec2<f32>;
    var phi_6713_: vec2<f32>;
    var phi_6829_: vec4<f32>;
    var phi_6831_: vec4<f32>;
    var phi_6833_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9485_: vec4<f32>;
    var phi_9500_: vec4<f32>;
    var phi_9501_: vec4<f32>;
    var phi_11538_: vec4<f32>;
    var phi_11539_: vec4<f32>;
    var phi_11540_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_12;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 0.9980469f) {
                phi_11539_ = vec4<f32>();
                phi_11540_ = false;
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
                    let _e112 = (_e61 * 0.5f);
                    let _e114 = (_e112 * vec2<f32>(_e79, _e83));
                    phi_3805_ = _e114;
                    local_2 = _e112;
                    if !(((_e108 & 2u) != 0u)) {
                        phi_3805_ = (round((_e114 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e120 = phi_3805_;
                    phi_3811_ = _e120;
                    if ((_e108 & 32u) != 0u) {
                        phi_3811_ = (_e120 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e125 = phi_3811_;
                    let _e129 = fma(_e125, _e100, ((vec2<f32>(_e87, _e91) * _e96) * vec2<f32>(-0.25f, -0.25f)));
                    let _e131 = ((_e108 & 16u) != 0u);
                    if _e131 {
                        let _e132 = _e104.xy;
                        let _e134 = (_e132 / _e100);
                        let _e137 = textureSampleGrad(global_4, global_6, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
                        phi_6600_ = _e137;
                        break;
                    }
                    phi_3928_ = vec4<f32>();
                    phi_3930_ = vec4<f32>();
                    phi_3932_ = 0u;
                    loop {
                        let _e140 = phi_3928_;
                        let _e142 = phi_3930_;
                        let _e144 = phi_3932_;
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
                            let _e153 = (_e150.x - 1i);
                            let _e157 = (_e150.y - 1i);
                            let _e159 = (_e148 + vec2<i32>(0i, 1i));
                            let _e164 = (_e148 + vec2<i32>(1i, 0i));
                            let _e169 = (_e148 + vec2<i32>(1i, 1i));
                            let _e176 = textureLoad(global_4, vec3<i32>(clamp(_e148.x, 0i, _e153), clamp(_e148.y, 0i, _e157), 0i).xy, 0i);
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e159.x, 0i, _e153), clamp(_e159.y, 0i, _e157), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e153), clamp(_e164.y, 0i, _e157), 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(clamp(_e169.x, 0i, _e153), clamp(_e169.y, 0i, _e157), 0i).xy, 0i);
                            let _e187 = (_e129 - vec2<f32>(_e148));
                            let _e205 = mix((mix(_e176, _e182, vec4(_e187.x)) + ((_e179 - _e176) * _e187.y)), (mix(_e185, _e179, vec4((1f - _e187.x))) + ((_e182 - _e185) * (1f - _e187.y))), vec4(step(1f, (_e187.x + _e187.y))));
                            let _e206 = vec4((_e144 == 0u));
                            phi_3928_ = select(_e205, _e140, _e206);
                            phi_3930_ = select(_e142, _e205, _e206);
                            phi_3932_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e531 = local_5;
                        phi_6584_ = _e531;
                    } else {
                        let _e214 = local;
                        let _e216 = local_1;
                        phi_6584_ = mix(_e214, _e216, vec4(fract(f32())));
                    }
                    let _e219 = phi_6584_;
                    phi_6599_ = _e219;
                    if ((_e108 & 1u) != 0u) {
                        phi_6599_ = vec4<f32>(_e219.x, _e219.y, _e219.z, select(0f, 1f, ((i32((round((_e219.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e236 = phi_6599_;
                    phi_6600_ = _e236;
                    break;
                }
            }
            let _e238 = phi_6600_;
            let _e239 = global_3.member[_e62].member_2;
            let _e240 = (_e239 + 1u);
            let _e244 = global_1.member[_e240].member_7;
            let _e248 = global_1.member[_e240].member_8;
            let _e252 = global_1.member[_e240].member_9;
            let _e256 = global_1.member[_e240].member_10;
            let _e257 = global_3.member[_e62].member_2;
            let _e258 = (_e257 + 1u);
            let _e262 = global_2.member[_e258].member;
            let _e266 = global_2.member[_e258].member_1;
            let _e270 = global_2.member[_e258].member_4;
            let _e274 = global_2.member[_e258].member_6;
            switch i32(0u) {
                default: {
                    let _e280 = local_2;
                    let _e281 = (_e280 * vec2<f32>(_e244, _e248));
                    phi_6700_ = _e281;
                    if !(((_e274 & 2u) != 0u)) {
                        phi_6700_ = (round((_e281 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e287 = phi_6700_;
                    phi_6713_ = _e287;
                    if ((_e274 & 32u) != 0u) {
                        phi_6713_ = (_e287 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e292 = phi_6713_;
                    let _e296 = fma(_e292, _e266, ((vec2<f32>(_e252, _e256) * _e262) * vec2<f32>(-0.25f, -0.25f)));
                    let _e298 = ((_e274 & 16u) != 0u);
                    if _e298 {
                        let _e299 = _e270.xy;
                        let _e301 = (_e299 / _e266);
                        let _e304 = textureSampleGrad(global_5, global_7, (_e296 / _e299), (_e65 / _e301), (_e66 / _e301));
                        phi_9501_ = _e304;
                        break;
                    }
                    phi_6829_ = vec4<f32>();
                    phi_6831_ = vec4<f32>();
                    phi_6833_ = 0u;
                    loop {
                        let _e307 = phi_6829_;
                        let _e309 = phi_6831_;
                        let _e311 = phi_6833_;
                        local_3 = _e309;
                        local_4 = _e307;
                        local_6 = _e309;
                        if (_e311 < select(1u, 2u, _e298)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e315 = vec2<i32>(floor(_e296));
                            let _e317 = vec2<i32>(_e270.xy);
                            let _e320 = (_e317.x - 1i);
                            let _e324 = (_e317.y - 1i);
                            let _e326 = (_e315 + vec2<i32>(0i, 1i));
                            let _e331 = (_e315 + vec2<i32>(1i, 0i));
                            let _e336 = (_e315 + vec2<i32>(1i, 1i));
                            let _e343 = textureLoad(global_5, vec3<i32>(clamp(_e315.x, 0i, _e320), clamp(_e315.y, 0i, _e324), 0i).xy, 0i);
                            let _e346 = textureLoad(global_5, vec3<i32>(clamp(_e326.x, 0i, _e320), clamp(_e326.y, 0i, _e324), 0i).xy, 0i);
                            let _e349 = textureLoad(global_5, vec3<i32>(clamp(_e331.x, 0i, _e320), clamp(_e331.y, 0i, _e324), 0i).xy, 0i);
                            let _e352 = textureLoad(global_5, vec3<i32>(clamp(_e336.x, 0i, _e320), clamp(_e336.y, 0i, _e324), 0i).xy, 0i);
                            let _e354 = (_e296 - vec2<f32>(_e315));
                            let _e372 = mix((mix(_e343, _e349, vec4(_e354.x)) + ((_e346 - _e343) * _e354.y)), (mix(_e352, _e346, vec4((1f - _e354.x))) + ((_e349 - _e352) * (1f - _e354.y))), vec4(step(1f, (_e354.x + _e354.y))));
                            let _e373 = vec4((_e311 == 0u));
                            phi_6829_ = select(_e372, _e307, _e373);
                            phi_6831_ = select(_e309, _e372, _e373);
                            phi_6833_ = (_e311 + 1u);
                        }
                    }
                    if !(_e298) {
                        let _e544 = local_6;
                        phi_9485_ = _e544;
                    } else {
                        let _e381 = local_3;
                        let _e383 = local_4;
                        phi_9485_ = mix(_e381, _e383, vec4(fract(f32())));
                    }
                    let _e386 = phi_9485_;
                    phi_9500_ = _e386;
                    if ((_e274 & 1u) != 0u) {
                        phi_9500_ = vec4<f32>(_e386.x, _e386.y, _e386.z, select(0f, 1f, ((i32((round((_e386.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e403 = phi_9500_;
                    phi_9501_ = _e403;
                    break;
                }
            }
            let _e405 = phi_9501_;
            let _e409 = global.member[_e70].member;
            let _e413 = global.member[_e70].member_3;
            let _e415 = _e238.xyz;
            let _e419 = fma((_e405.xyz - _e415), vec3(_e413.w), _e415);
            let _e423 = fma((_e405.w - _e238.w), _e413.w, _e238.w);
            let _e425 = fma(2.0078433f, step(_e423, -0.50392157f), _e423);
            let _e427 = fma(-2.0078433f, step(1.5039216f, _e425), _e425);
            let _e430 = fma(2.0078433f, step(_e419.x, -1.0039216f), _e419.x);
            let _e435 = fma(2.0078433f, step(_e419.y, -1.0039216f), _e419.y);
            let _e440 = fma(2.0078433f, step(_e419.z, -1.0039216f), _e419.z);
            let _e445 = _e413.xyz;
            let _e448 = fma((_e409.xyz - _e445), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e430), _e430), fma(-2.0078433f, step(1.0039216f, _e435), _e435), fma(-2.0078433f, step(1.0039216f, _e440), _e440), _e427).xyz, _e445);
            let _e450 = fma(_e427, _e409.w, 0f);
            let _e453 = fma(2.0078433f, step(_e448.x, -0.50392157f), _e448.x);
            let _e459 = fma(2.0078433f, step(_e448.y, -0.50392157f), _e448.y);
            let _e465 = fma(2.0078433f, step(_e448.z, -0.50392157f), _e448.z);
            let _e470 = fma(2.0078433f, step(_e450, -0.50392157f), _e450);
            let _e473 = clamp(fma(-2.0078433f, step(1.5039216f, _e470), _e470), 0f, 1f);
            let _e479 = global.member[_e70].member_5[3i];
            if (clamp(_e427, 0f, 1f) < _e479) {
                phi_11539_ = vec4<f32>();
                phi_11540_ = false;
                break;
            }
            let _e481 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e453), _e453), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e459), _e459), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e465), _e465), 0f, 1f), _e473);
            let _e486 = vec4<f32>(_e481.x, _e481.y, _e481.z, _e473);
            let _e490 = global_3.member[_e62].member_4;
            phi_11538_ = _e486;
            if (_e490 > 0u) {
                let _e511 = (f32(((_e490 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11538_ = mix(_e486, vec4<f32>((f32(((_e490 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e490 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e490 >> u32(8u)) & 255u)) * 0.003921569f), _e511), vec4(_e511));
            }
            let _e516 = phi_11538_;
            phi_11539_ = _e516;
            phi_11540_ = true;
            break;
        }
    }
    let _e518 = phi_11539_;
    let _e520 = phi_11540_;
    if !(_e520) {
        discard;
    }
    global_13 = _e518;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: vec4<f32>, @location(3) @interpolate(flat) param_4: u32) -> @location(0) vec4<f32> {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    function_();
    let _e11 = global_13;
    return _e11;
}
