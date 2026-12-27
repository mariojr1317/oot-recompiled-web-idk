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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e55 = global_8;
    let _e56 = global_9;
    let _e57 = global_10;
    let _e58 = global_11;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e56);
            let _e62 = dpdy(_e56);
            let _e66 = global_3.member[_e58].member;
            if (_e55.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e71 = global_3.member[_e58].member_2;
            let _e75 = global_1.member[_e71].member_7;
            let _e79 = global_1.member[_e71].member_8;
            let _e83 = global_1.member[_e71].member_9;
            let _e87 = global_1.member[_e71].member_10;
            let _e88 = global_3.member[_e58].member_2;
            let _e92 = global_2.member[_e88].member;
            let _e96 = global_2.member[_e88].member_1;
            let _e100 = global_2.member[_e88].member_4;
            let _e104 = global_2.member[_e88].member_6;
            switch i32(0u) {
                default: {
                    let _e108 = (_e56 * 1f);
                    let _e110 = (_e108 * vec2<f32>(_e75, _e79));
                    phi_3800_ = _e110;
                    local_2 = _e108;
                    if !(((_e104 & 2u) != 0u)) {
                        phi_3800_ = (round((_e110 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e116 = phi_3800_;
                    phi_3806_ = _e116;
                    if ((_e104 & 32u) != 0u) {
                        phi_3806_ = (_e116 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e121 = phi_3806_;
                    let _e125 = fma(_e121, _e96, ((vec2<f32>(_e83, _e87) * _e92) * vec2<f32>(-0.25f, -0.25f)));
                    let _e127 = ((_e104 & 16u) != 0u);
                    if _e127 {
                        let _e128 = _e100.xy;
                        let _e130 = (_e128 / _e96);
                        let _e133 = textureSampleGrad(global_4, global_6, (_e125 / _e128), (_e61 / _e130), (_e62 / _e130));
                        phi_6595_ = _e133;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e136 = phi_3923_;
                        let _e138 = phi_3925_;
                        let _e140 = phi_3927_;
                        local = _e138;
                        local_1 = _e136;
                        local_5 = _e138;
                        if (_e140 < select(1u, 2u, _e127)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e144 = vec2<i32>(floor(_e125));
                            let _e146 = vec2<i32>(_e100.xy);
                            let _e147 = (vec2<i32>(1i, 1i) * _e146);
                            let _e150 = (((_e144 % _e147) + _e147) % _e147);
                            let _e152 = (_e147 - vec2<i32>(1i, 1i));
                            let _e154 = select((_e152 - _e150), _e150, (_e150 < _e146));
                            let _e158 = ((((_e144 + vec2<i32>(0i, 1i)) % _e147) + _e147) % _e147);
                            let _e161 = select((_e152 - _e158), _e158, (_e158 < _e146));
                            let _e165 = ((((_e144 + vec2<i32>(1i, 0i)) % _e147) + _e147) % _e147);
                            let _e168 = select((_e152 - _e165), _e165, (_e165 < _e146));
                            let _e172 = ((((_e144 + vec2<i32>(1i, 1i)) % _e147) + _e147) % _e147);
                            let _e175 = select((_e152 - _e172), _e172, (_e172 < _e146));
                            let _e180 = textureLoad(global_4, vec3<i32>(_e154.x, _e154.y, 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(_e161.x, _e161.y, 0i).xy, 0i);
                            let _e190 = textureLoad(global_4, vec3<i32>(_e168.x, _e168.y, 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(_e175.x, _e175.y, 0i).xy, 0i);
                            let _e197 = (_e125 - vec2<f32>(_e144));
                            let _e215 = mix((mix(_e180, _e190, vec4(_e197.x)) + ((_e185 - _e180) * _e197.y)), (mix(_e195, _e185, vec4((1f - _e197.x))) + ((_e190 - _e195) * (1f - _e197.y))), vec4(step(1f, (_e197.x + _e197.y))));
                            let _e216 = vec4((_e140 == 0u));
                            phi_3923_ = select(_e215, _e136, _e216);
                            phi_3925_ = select(_e138, _e215, _e216);
                            phi_3927_ = (_e140 + 1u);
                        }
                    }
                    if !(_e127) {
                        let _e505 = local_5;
                        phi_6579_ = _e505;
                    } else {
                        let _e224 = local;
                        let _e226 = local_1;
                        phi_6579_ = mix(_e224, _e226, vec4(fract(f32())));
                    }
                    let _e229 = phi_6579_;
                    phi_6595_ = _e229;
                    break;
                }
            }
            let _e231 = phi_6595_;
            let _e232 = global_3.member[_e58].member_2;
            let _e233 = (_e232 + 1u);
            let _e237 = global_1.member[_e233].member_7;
            let _e241 = global_1.member[_e233].member_8;
            let _e245 = global_1.member[_e233].member_9;
            let _e249 = global_1.member[_e233].member_10;
            let _e250 = global_3.member[_e58].member_2;
            let _e251 = (_e250 + 1u);
            let _e255 = global_2.member[_e251].member;
            let _e259 = global_2.member[_e251].member_1;
            let _e263 = global_2.member[_e251].member_4;
            let _e267 = global_2.member[_e251].member_6;
            switch i32(0u) {
                default: {
                    let _e273 = local_2;
                    let _e274 = (_e273 * vec2<f32>(_e237, _e241));
                    phi_6695_ = _e274;
                    if !(((_e267 & 2u) != 0u)) {
                        phi_6695_ = (round((_e274 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e280 = phi_6695_;
                    phi_6708_ = _e280;
                    if ((_e267 & 32u) != 0u) {
                        phi_6708_ = (_e280 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e285 = phi_6708_;
                    let _e289 = fma(_e285, _e259, ((vec2<f32>(_e245, _e249) * _e255) * vec2<f32>(-0.25f, -0.25f)));
                    let _e291 = ((_e267 & 16u) != 0u);
                    if _e291 {
                        let _e292 = _e263.xy;
                        let _e294 = (_e292 / _e259);
                        let _e297 = textureSampleGrad(global_5, global_7, (_e289 / _e292), (_e61 / _e294), (_e62 / _e294));
                        phi_9496_ = _e297;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e300 = phi_6824_;
                        let _e302 = phi_6826_;
                        let _e304 = phi_6828_;
                        local_3 = _e302;
                        local_4 = _e300;
                        local_6 = _e302;
                        if (_e304 < select(1u, 2u, _e291)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e308 = vec2<i32>(floor(_e289));
                            let _e310 = vec2<i32>(_e263.xy);
                            let _e311 = (vec2<i32>(1i, 1i) * _e310);
                            let _e314 = (((_e308 % _e311) + _e311) % _e311);
                            let _e316 = (_e311 - vec2<i32>(1i, 1i));
                            let _e318 = select((_e316 - _e314), _e314, (_e314 < _e310));
                            let _e322 = ((((_e308 + vec2<i32>(0i, 1i)) % _e311) + _e311) % _e311);
                            let _e325 = select((_e316 - _e322), _e322, (_e322 < _e310));
                            let _e329 = ((((_e308 + vec2<i32>(1i, 0i)) % _e311) + _e311) % _e311);
                            let _e332 = select((_e316 - _e329), _e329, (_e329 < _e310));
                            let _e336 = ((((_e308 + vec2<i32>(1i, 1i)) % _e311) + _e311) % _e311);
                            let _e339 = select((_e316 - _e336), _e336, (_e336 < _e310));
                            let _e344 = textureLoad(global_5, vec3<i32>(_e318.x, _e318.y, 0i).xy, 0i);
                            let _e349 = textureLoad(global_5, vec3<i32>(_e325.x, _e325.y, 0i).xy, 0i);
                            let _e354 = textureLoad(global_5, vec3<i32>(_e332.x, _e332.y, 0i).xy, 0i);
                            let _e359 = textureLoad(global_5, vec3<i32>(_e339.x, _e339.y, 0i).xy, 0i);
                            let _e361 = (_e289 - vec2<f32>(_e308));
                            let _e379 = mix((mix(_e344, _e354, vec4(_e361.x)) + ((_e349 - _e344) * _e361.y)), (mix(_e359, _e349, vec4((1f - _e361.x))) + ((_e354 - _e359) * (1f - _e361.y))), vec4(step(1f, (_e361.x + _e361.y))));
                            let _e380 = vec4((_e304 == 0u));
                            phi_6824_ = select(_e379, _e300, _e380);
                            phi_6826_ = select(_e302, _e379, _e380);
                            phi_6828_ = (_e304 + 1u);
                        }
                    }
                    if !(_e291) {
                        let _e517 = local_6;
                        phi_9480_ = _e517;
                    } else {
                        let _e388 = local_3;
                        let _e390 = local_4;
                        phi_9480_ = mix(_e388, _e390, vec4(fract(f32())));
                    }
                    let _e393 = phi_9480_;
                    phi_9496_ = _e393;
                    break;
                }
            }
            let _e395 = phi_9496_;
            let _e399 = global.member[_e66].member_3;
            let _e401 = _e231.xyz;
            let _e405 = fma((_e395.xyz - _e401), vec3(_e399.w), _e401);
            let _e406 = fma(0f, 0f, 1f);
            let _e408 = fma(2.0078433f, step(_e406, -0.50392157f), _e406);
            let _e410 = fma(-2.0078433f, step(1.5039216f, _e408), _e408);
            let _e413 = fma(2.0078433f, step(_e405.x, -0.50392157f), _e405.x);
            let _e418 = fma(2.0078433f, step(_e405.y, -0.50392157f), _e405.y);
            let _e423 = fma(2.0078433f, step(_e405.z, -0.50392157f), _e405.z);
            let _e429 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e413), _e413), fma(-2.0078433f, step(1.5039216f, _e418), _e418), fma(-2.0078433f, step(1.5039216f, _e423), _e423), _e410).xyz, _e57.xyz, vec3<f32>(0f, 0f, 0f));
            let _e431 = fma(_e410, _e57.w, 0f);
            let _e434 = fma(2.0078433f, step(_e429.x, -0.50392157f), _e429.x);
            let _e440 = fma(2.0078433f, step(_e429.y, -0.50392157f), _e429.y);
            let _e446 = fma(2.0078433f, step(_e429.z, -0.50392157f), _e429.z);
            let _e451 = fma(2.0078433f, step(_e431, -0.50392157f), _e431);
            let _e454 = clamp(fma(-2.0078433f, step(1.5039216f, _e451), _e451), 0f, 1f);
            let _e455 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e434), _e434), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e440), _e440), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e446), _e446), 0f, 1f), _e454);
            let _e460 = vec4<f32>(_e455.x, _e455.y, _e455.z, _e454);
            let _e464 = global_3.member[_e58].member_4;
            phi_11533_ = _e460;
            if (_e464 > 0u) {
                let _e485 = (f32(((_e464 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e460, vec4<f32>((f32(((_e464 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e464 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e464 >> u32(8u)) & 255u)) * 0.003921569f), _e485), vec4(_e485));
            }
            let _e490 = phi_11533_;
            phi_11534_ = _e490;
            phi_11535_ = true;
            break;
        }
    }
    let _e492 = phi_11534_;
    let _e494 = phi_11535_;
    if !(_e494) {
        discard;
    }
    global_12 = _e492;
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
