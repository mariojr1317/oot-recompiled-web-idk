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
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e62 = global_8;
    let _e63 = global_9;
    let _e64 = global_10;
    let _e65 = global_11;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_3.member[_e65].member_2;
            let _e82 = global_1.member[_e78].member_7;
            let _e86 = global_1.member[_e78].member_8;
            let _e90 = global_1.member[_e78].member_9;
            let _e94 = global_1.member[_e78].member_10;
            let _e95 = global_3.member[_e65].member_2;
            let _e99 = global_2.member[_e95].member;
            let _e103 = global_2.member[_e95].member_1;
            let _e107 = global_2.member[_e95].member_4;
            let _e111 = global_2.member[_e95].member_6;
            switch i32(0u) {
                default: {
                    let _e115 = (_e63 * 1f);
                    let _e117 = (_e115 * vec2<f32>(_e82, _e86));
                    phi_3800_ = _e117;
                    local_2 = _e115;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3800_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3800_;
                    phi_3806_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3806_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3806_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_6, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6595_ = _e140;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e143 = phi_3923_;
                        let _e145 = phi_3925_;
                        let _e147 = phi_3927_;
                        local = _e145;
                        local_1 = _e143;
                        local_5 = _e145;
                        if (_e147 < select(1u, 2u, _e134)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e151 = vec2<i32>(floor(_e132));
                            let _e153 = vec2<i32>(_e107.xy);
                            let _e154 = (vec2<i32>(1i, 1i) * _e153);
                            let _e157 = (((_e151 % _e154) + _e154) % _e154);
                            let _e159 = (_e154 - vec2<i32>(1i, 1i));
                            let _e165 = (_e153.y - 1i);
                            let _e167 = (_e151 + vec2<i32>(0i, 1i));
                            let _e170 = (((_e167 % _e154) + _e154) % _e154);
                            let _e177 = (_e151 + vec2<i32>(1i, 0i));
                            let _e180 = (((_e177 % _e154) + _e154) % _e154);
                            let _e187 = (_e151 + vec2<i32>(1i, 1i));
                            let _e190 = (((_e187 % _e154) + _e154) % _e154);
                            let _e199 = textureLoad(global_4, vec3<i32>(select((_e159 - _e157), _e157, (_e157 < _e153)).x, clamp(_e151.y, 0i, _e165), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e159 - _e170), _e170, (_e170 < _e153)).x, clamp(_e167.y, 0i, _e165), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(select((_e159 - _e180), _e180, (_e180 < _e153)).x, clamp(_e177.y, 0i, _e165), 0i).xy, 0i);
                            let _e208 = textureLoad(global_4, vec3<i32>(select((_e159 - _e190), _e190, (_e190 < _e153)).x, clamp(_e187.y, 0i, _e165), 0i).xy, 0i);
                            let _e210 = (_e132 - vec2<f32>(_e151));
                            let _e228 = mix((mix(_e199, _e205, vec4(_e210.x)) + ((_e202 - _e199) * _e210.y)), (mix(_e208, _e202, vec4((1f - _e210.x))) + ((_e205 - _e208) * (1f - _e210.y))), vec4(step(1f, (_e210.x + _e210.y))));
                            let _e229 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e228, _e143, _e229);
                            phi_3925_ = select(_e145, _e228, _e229);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e533 = local_5;
                        phi_6579_ = _e533;
                    } else {
                        let _e237 = local;
                        let _e239 = local_1;
                        phi_6579_ = mix(_e237, _e239, vec4(fract(f32())));
                    }
                    let _e242 = phi_6579_;
                    phi_6595_ = _e242;
                    break;
                }
            }
            let _e244 = phi_6595_;
            let _e245 = global_3.member[_e65].member_2;
            let _e246 = (_e245 + 1u);
            let _e250 = global_1.member[_e246].member_7;
            let _e254 = global_1.member[_e246].member_8;
            let _e258 = global_1.member[_e246].member_9;
            let _e262 = global_1.member[_e246].member_10;
            let _e263 = global_3.member[_e65].member_2;
            let _e264 = (_e263 + 1u);
            let _e268 = global_2.member[_e264].member;
            let _e272 = global_2.member[_e264].member_1;
            let _e276 = global_2.member[_e264].member_4;
            let _e280 = global_2.member[_e264].member_6;
            switch i32(0u) {
                default: {
                    let _e286 = local_2;
                    let _e287 = (_e286 * vec2<f32>(_e250, _e254));
                    phi_6695_ = _e287;
                    if !(((_e280 & 2u) != 0u)) {
                        phi_6695_ = (round((_e287 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e293 = phi_6695_;
                    phi_6708_ = _e293;
                    if ((_e280 & 32u) != 0u) {
                        phi_6708_ = (_e293 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e298 = phi_6708_;
                    let _e302 = fma(_e298, _e272, ((vec2<f32>(_e258, _e262) * _e268) * vec2<f32>(-0.25f, -0.25f)));
                    let _e304 = ((_e280 & 16u) != 0u);
                    if _e304 {
                        let _e305 = _e276.xy;
                        let _e307 = (_e305 / _e272);
                        let _e310 = textureSampleGrad(global_5, global_7, (_e302 / _e305), (_e68 / _e307), (_e69 / _e307));
                        phi_9496_ = _e310;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e313 = phi_6824_;
                        let _e315 = phi_6826_;
                        let _e317 = phi_6828_;
                        local_3 = _e315;
                        local_4 = _e313;
                        local_6 = _e315;
                        if (_e317 < select(1u, 2u, _e304)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e321 = vec2<i32>(floor(_e302));
                            let _e323 = vec2<i32>(_e276.xy);
                            let _e324 = (vec2<i32>(1i, 1i) * _e323);
                            let _e327 = (((_e321 % _e324) + _e324) % _e324);
                            let _e329 = (_e324 - vec2<i32>(1i, 1i));
                            let _e331 = select((_e329 - _e327), _e327, (_e327 < _e323));
                            let _e335 = ((((_e321 + vec2<i32>(0i, 1i)) % _e324) + _e324) % _e324);
                            let _e338 = select((_e329 - _e335), _e335, (_e335 < _e323));
                            let _e342 = ((((_e321 + vec2<i32>(1i, 0i)) % _e324) + _e324) % _e324);
                            let _e345 = select((_e329 - _e342), _e342, (_e342 < _e323));
                            let _e349 = ((((_e321 + vec2<i32>(1i, 1i)) % _e324) + _e324) % _e324);
                            let _e352 = select((_e329 - _e349), _e349, (_e349 < _e323));
                            let _e357 = textureLoad(global_5, vec3<i32>(_e331.x, _e331.y, 0i).xy, 0i);
                            let _e362 = textureLoad(global_5, vec3<i32>(_e338.x, _e338.y, 0i).xy, 0i);
                            let _e367 = textureLoad(global_5, vec3<i32>(_e345.x, _e345.y, 0i).xy, 0i);
                            let _e372 = textureLoad(global_5, vec3<i32>(_e352.x, _e352.y, 0i).xy, 0i);
                            let _e374 = (_e302 - vec2<f32>(_e321));
                            let _e392 = mix((mix(_e357, _e367, vec4(_e374.x)) + ((_e362 - _e357) * _e374.y)), (mix(_e372, _e362, vec4((1f - _e374.x))) + ((_e367 - _e372) * (1f - _e374.y))), vec4(step(1f, (_e374.x + _e374.y))));
                            let _e393 = vec4((_e317 == 0u));
                            phi_6824_ = select(_e392, _e313, _e393);
                            phi_6826_ = select(_e315, _e392, _e393);
                            phi_6828_ = (_e317 + 1u);
                        }
                    }
                    if !(_e304) {
                        let _e545 = local_6;
                        phi_9480_ = _e545;
                    } else {
                        let _e401 = local_3;
                        let _e403 = local_4;
                        phi_9480_ = mix(_e401, _e403, vec4(fract(f32())));
                    }
                    let _e406 = phi_9480_;
                    phi_9496_ = _e406;
                    break;
                }
            }
            let _e408 = phi_9496_;
            let _e412 = global.member[_e73].member_3;
            let _e414 = _e244.xyz;
            let _e418 = fma((_e408.xyz - _e414), vec3(_e412.w), _e414);
            let _e419 = fma(0f, 0f, 1f);
            let _e421 = fma(2.0078433f, step(_e419, -0.50392157f), _e419);
            let _e426 = fma(2.0078433f, step(_e418.x, -0.50392157f), _e418.x);
            let _e431 = fma(2.0078433f, step(_e418.y, -0.50392157f), _e418.y);
            let _e436 = fma(2.0078433f, step(_e418.z, -0.50392157f), _e418.z);
            let _e442 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e426), _e426), fma(-2.0078433f, step(1.5039216f, _e431), _e431), fma(-2.0078433f, step(1.5039216f, _e436), _e436), fma(-2.0078433f, step(1.5039216f, _e421), _e421)).xyz, _e64.xyz, vec3<f32>(0f, 0f, 0f));
            let _e445 = fma(2.0078433f, step(_e442.x, -0.50392157f), _e442.x);
            let _e451 = fma(2.0078433f, step(_e442.y, -0.50392157f), _e442.y);
            let _e457 = fma(2.0078433f, step(_e442.z, -0.50392157f), _e442.z);
            let _e465 = global.member[_e73].member_4;
            let _e476 = ((((_e465.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e445), _e445), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e451), _e451), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e457), _e457), 0f, 1f), f32()).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e480 = vec4<f32>(_e476.x, _e476.y, _e476.z, 1f);
            let _e486 = vec4<f32>(_e480.x, _e480.y, _e480.z, min(0.03137255f, 0.02745098f));
            let _e490 = global_3.member[_e65].member_4;
            phi_11528_ = _e486;
            if (_e490 > 0u) {
                let _e511 = (f32(((_e490 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e486, vec4<f32>((f32(((_e490 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e490 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e490 >> u32(8u)) & 255u)) * 0.003921569f), _e511), vec4(_e511));
            }
            let _e516 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e516;
            phi_11531_ = true;
            break;
        }
    }
    let _e518 = phi_11529_;
    let _e520 = phi_11530_;
    let _e522 = phi_11531_;
    if !(_e522) {
        discard;
    }
    global_12 = _e520;
    global_13 = _e518;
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
