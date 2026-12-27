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

    let _e63 = global_8;
    let _e64 = global_9;
    let _e65 = global_10;
    let _e66 = global_11;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e64);
            let _e70 = dpdy(_e64);
            let _e74 = global_3.member[_e66].member;
            if (_e63.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e79 = global_3.member[_e66].member_2;
            let _e83 = global_1.member[_e79].member_7;
            let _e87 = global_1.member[_e79].member_8;
            let _e91 = global_1.member[_e79].member_9;
            let _e95 = global_1.member[_e79].member_10;
            let _e96 = global_3.member[_e66].member_2;
            let _e100 = global_2.member[_e96].member;
            let _e104 = global_2.member[_e96].member_1;
            let _e108 = global_2.member[_e96].member_4;
            let _e112 = global_2.member[_e96].member_6;
            switch i32(0u) {
                default: {
                    let _e116 = (_e64 * 1f);
                    let _e118 = (_e116 * vec2<f32>(_e83, _e87));
                    phi_3800_ = _e118;
                    local_2 = _e116;
                    if !(((_e112 & 2u) != 0u)) {
                        phi_3800_ = (round((_e118 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e124 = phi_3800_;
                    phi_3806_ = _e124;
                    if ((_e112 & 32u) != 0u) {
                        phi_3806_ = (_e124 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e129 = phi_3806_;
                    let _e133 = fma(_e129, _e104, ((vec2<f32>(_e91, _e95) * _e100) * vec2<f32>(-0.25f, -0.25f)));
                    let _e135 = ((_e112 & 16u) != 0u);
                    if _e135 {
                        let _e136 = _e108.xy;
                        let _e138 = (_e136 / _e104);
                        let _e141 = textureSampleGrad(global_4, global_6, (_e133 / _e136), (_e69 / _e138), (_e70 / _e138));
                        phi_6595_ = _e141;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e144 = phi_3923_;
                        let _e146 = phi_3925_;
                        let _e148 = phi_3927_;
                        local = _e146;
                        local_1 = _e144;
                        local_5 = _e146;
                        if (_e148 < select(1u, 2u, _e135)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e152 = vec2<i32>(floor(_e133));
                            let _e154 = vec2<i32>(_e108.xy);
                            let _e155 = (vec2<i32>(2i, 2i) * _e154);
                            let _e158 = (((_e152 % _e155) + _e155) % _e155);
                            let _e160 = (_e155 - vec2<i32>(1i, 1i));
                            let _e162 = select((_e160 - _e158), _e158, (_e158 < _e154));
                            let _e166 = ((((_e152 + vec2<i32>(0i, 1i)) % _e155) + _e155) % _e155);
                            let _e169 = select((_e160 - _e166), _e166, (_e166 < _e154));
                            let _e173 = ((((_e152 + vec2<i32>(1i, 0i)) % _e155) + _e155) % _e155);
                            let _e176 = select((_e160 - _e173), _e173, (_e173 < _e154));
                            let _e180 = ((((_e152 + vec2<i32>(1i, 1i)) % _e155) + _e155) % _e155);
                            let _e183 = select((_e160 - _e180), _e180, (_e180 < _e154));
                            let _e188 = textureLoad(global_4, vec3<i32>(_e162.x, _e162.y, 0i).xy, 0i);
                            let _e193 = textureLoad(global_4, vec3<i32>(_e169.x, _e169.y, 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(_e176.x, _e176.y, 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(_e183.x, _e183.y, 0i).xy, 0i);
                            let _e205 = (_e133 - vec2<f32>(_e152));
                            let _e223 = mix((mix(_e188, _e198, vec4(_e205.x)) + ((_e193 - _e188) * _e205.y)), (mix(_e203, _e193, vec4((1f - _e205.x))) + ((_e198 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e148 == 0u));
                            phi_3923_ = select(_e223, _e144, _e224);
                            phi_3925_ = select(_e146, _e223, _e224);
                            phi_3927_ = (_e148 + 1u);
                        }
                    }
                    if !(_e135) {
                        let _e541 = local_5;
                        phi_6579_ = _e541;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6594_ = _e237;
                    if ((_e112 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e237.x, _e237.y, _e237.z, select(0f, 1f, ((i32((round((_e237.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e254 = phi_6594_;
                    phi_6595_ = _e254;
                    break;
                }
            }
            let _e256 = phi_6595_;
            let _e257 = global_3.member[_e66].member_2;
            let _e258 = (_e257 + 1u);
            let _e262 = global_1.member[_e258].member_7;
            let _e266 = global_1.member[_e258].member_8;
            let _e270 = global_1.member[_e258].member_9;
            let _e274 = global_1.member[_e258].member_10;
            let _e275 = global_3.member[_e66].member_2;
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
                        let _e322 = textureSampleGrad(global_5, global_7, (_e314 / _e317), (_e69 / _e319), (_e70 / _e319));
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
                            let _e338 = (_e335.x - 1i);
                            let _e342 = (_e335.y - 1i);
                            let _e344 = (_e333 + vec2<i32>(0i, 1i));
                            let _e349 = (_e333 + vec2<i32>(1i, 0i));
                            let _e354 = (_e333 + vec2<i32>(1i, 1i));
                            let _e361 = textureLoad(global_5, vec3<i32>(clamp(_e333.x, 0i, _e338), clamp(_e333.y, 0i, _e342), 0i).xy, 0i);
                            let _e364 = textureLoad(global_5, vec3<i32>(clamp(_e344.x, 0i, _e338), clamp(_e344.y, 0i, _e342), 0i).xy, 0i);
                            let _e367 = textureLoad(global_5, vec3<i32>(clamp(_e349.x, 0i, _e338), clamp(_e349.y, 0i, _e342), 0i).xy, 0i);
                            let _e370 = textureLoad(global_5, vec3<i32>(clamp(_e354.x, 0i, _e338), clamp(_e354.y, 0i, _e342), 0i).xy, 0i);
                            let _e372 = (_e314 - vec2<f32>(_e333));
                            let _e390 = mix((mix(_e361, _e367, vec4(_e372.x)) + ((_e364 - _e361) * _e372.y)), (mix(_e370, _e364, vec4((1f - _e372.x))) + ((_e367 - _e370) * (1f - _e372.y))), vec4(step(1f, (_e372.x + _e372.y))));
                            let _e391 = vec4((_e329 == 0u));
                            phi_6824_ = select(_e390, _e325, _e391);
                            phi_6826_ = select(_e327, _e390, _e391);
                            phi_6828_ = (_e329 + 1u);
                        }
                    }
                    if !(_e316) {
                        let _e554 = local_6;
                        phi_9480_ = _e554;
                    } else {
                        let _e399 = local_3;
                        let _e401 = local_4;
                        phi_9480_ = mix(_e399, _e401, vec4(fract(f32())));
                    }
                    let _e404 = phi_9480_;
                    phi_9495_ = _e404;
                    if ((_e292 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e404.x, _e404.y, _e404.z, select(0f, 1f, ((i32((round((_e404.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e421 = phi_9495_;
                    phi_9496_ = _e421;
                    break;
                }
            }
            let _e423 = phi_9496_;
            let _e426 = fma(_e256.xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e429 = fma(_e256.w, _e65.w, 0f);
            let _e431 = fma(2.0078433f, step(_e429, -0.50392157f), _e429);
            let _e436 = fma(2.0078433f, step(_e426.x, -0.50392157f), _e426.x);
            let _e441 = fma(2.0078433f, step(_e426.y, -0.50392157f), _e426.y);
            let _e446 = fma(2.0078433f, step(_e426.z, -0.50392157f), _e426.z);
            let _e450 = vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e436), _e436), fma(-2.0078433f, step(1.5039216f, _e441), _e441), fma(-2.0078433f, step(1.5039216f, _e446), _e446), fma(-2.0078433f, step(1.5039216f, _e431), _e431)).xyz;
            let _e453 = fma((vec3<f32>(1f, 1f, 1f) - _e450), _e423.xyz, _e450);
            let _e456 = fma(2.0078433f, step(_e453.x, -0.50392157f), _e453.x);
            let _e462 = fma(2.0078433f, step(_e453.y, -0.50392157f), _e453.y);
            let _e468 = fma(2.0078433f, step(_e453.z, -0.50392157f), _e453.z);
            let _e476 = global.member[_e74].member_4;
            let _e486 = ((((_e476.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e462), _e462), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e468), _e468), 0f, 1f), f32()).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e490 = vec4<f32>(_e486.x, _e486.y, _e486.z, 1f);
            let _e496 = vec4<f32>(_e490.x, _e490.y, _e490.z, min(0.03137255f, 0.02745098f));
            let _e500 = global_3.member[_e66].member_4;
            phi_11533_ = _e496;
            if (_e500 > 0u) {
                let _e521 = (f32(((_e500 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e496, vec4<f32>((f32(((_e500 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e500 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e500 >> u32(8u)) & 255u)) * 0.003921569f), _e521), vec4(_e521));
            }
            let _e526 = phi_11533_;
            phi_11534_ = _e526;
            phi_11535_ = true;
            break;
        }
    }
    let _e528 = phi_11534_;
    let _e530 = phi_11535_;
    if !(_e530) {
        discard;
    }
    global_12 = _e528;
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
