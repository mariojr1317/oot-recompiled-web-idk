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

    let _e56 = global_8;
    let _e57 = global_9;
    let _e58 = global_11;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e57);
            let _e62 = dpdy(_e57);
            let _e66 = global_3.member[_e58].member;
            if (_e56.z > 0.9980469f) {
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
                    let _e108 = (_e57 * 1f);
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
                        let _e548 = local_5;
                        phi_6579_ = _e548;
                    } else {
                        let _e224 = local;
                        let _e226 = local_1;
                        phi_6579_ = mix(_e224, _e226, vec4(fract(f32())));
                    }
                    let _e229 = phi_6579_;
                    phi_6594_ = _e229;
                    if ((_e104 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e229.x, _e229.y, _e229.z, select(0f, 1f, ((i32((round((_e229.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e246 = phi_6594_;
                    phi_6595_ = _e246;
                    break;
                }
            }
            let _e248 = phi_6595_;
            let _e249 = global_3.member[_e58].member_2;
            let _e250 = (_e249 + 1u);
            let _e254 = global_1.member[_e250].member_7;
            let _e258 = global_1.member[_e250].member_8;
            let _e262 = global_1.member[_e250].member_9;
            let _e266 = global_1.member[_e250].member_10;
            let _e267 = global_3.member[_e58].member_2;
            let _e268 = (_e267 + 1u);
            let _e272 = global_2.member[_e268].member;
            let _e276 = global_2.member[_e268].member_1;
            let _e280 = global_2.member[_e268].member_4;
            let _e284 = global_2.member[_e268].member_6;
            switch i32(0u) {
                default: {
                    let _e290 = local_2;
                    let _e291 = (_e290 * vec2<f32>(_e254, _e258));
                    phi_6695_ = _e291;
                    if !(((_e284 & 2u) != 0u)) {
                        phi_6695_ = (round((_e291 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e297 = phi_6695_;
                    phi_6708_ = _e297;
                    if ((_e284 & 32u) != 0u) {
                        phi_6708_ = (_e297 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e302 = phi_6708_;
                    let _e306 = fma(_e302, _e276, ((vec2<f32>(_e262, _e266) * _e272) * vec2<f32>(-0.25f, -0.25f)));
                    let _e308 = ((_e284 & 16u) != 0u);
                    if _e308 {
                        let _e309 = _e280.xy;
                        let _e311 = (_e309 / _e276);
                        let _e314 = textureSampleGrad(global_5, global_7, (_e306 / _e309), (_e61 / _e311), (_e62 / _e311));
                        phi_9496_ = _e314;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e317 = phi_6824_;
                        let _e319 = phi_6826_;
                        let _e321 = phi_6828_;
                        local_3 = _e319;
                        local_4 = _e317;
                        local_6 = _e319;
                        if (_e321 < select(1u, 2u, _e308)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e325 = vec2<i32>(floor(_e306));
                            let _e327 = vec2<i32>(_e280.xy);
                            let _e328 = (vec2<i32>(1i, 1i) * _e327);
                            let _e331 = (((_e325 % _e328) + _e328) % _e328);
                            let _e333 = (_e328 - vec2<i32>(1i, 1i));
                            let _e335 = select((_e333 - _e331), _e331, (_e331 < _e327));
                            let _e339 = ((((_e325 + vec2<i32>(0i, 1i)) % _e328) + _e328) % _e328);
                            let _e342 = select((_e333 - _e339), _e339, (_e339 < _e327));
                            let _e346 = ((((_e325 + vec2<i32>(1i, 0i)) % _e328) + _e328) % _e328);
                            let _e349 = select((_e333 - _e346), _e346, (_e346 < _e327));
                            let _e353 = ((((_e325 + vec2<i32>(1i, 1i)) % _e328) + _e328) % _e328);
                            let _e356 = select((_e333 - _e353), _e353, (_e353 < _e327));
                            let _e361 = textureLoad(global_5, vec3<i32>(_e335.x, _e335.y, 0i).xy, 0i);
                            let _e366 = textureLoad(global_5, vec3<i32>(_e342.x, _e342.y, 0i).xy, 0i);
                            let _e371 = textureLoad(global_5, vec3<i32>(_e349.x, _e349.y, 0i).xy, 0i);
                            let _e376 = textureLoad(global_5, vec3<i32>(_e356.x, _e356.y, 0i).xy, 0i);
                            let _e378 = (_e306 - vec2<f32>(_e325));
                            let _e396 = mix((mix(_e361, _e371, vec4(_e378.x)) + ((_e366 - _e361) * _e378.y)), (mix(_e376, _e366, vec4((1f - _e378.x))) + ((_e371 - _e376) * (1f - _e378.y))), vec4(step(1f, (_e378.x + _e378.y))));
                            let _e397 = vec4((_e321 == 0u));
                            phi_6824_ = select(_e396, _e317, _e397);
                            phi_6826_ = select(_e319, _e396, _e397);
                            phi_6828_ = (_e321 + 1u);
                        }
                    }
                    if !(_e308) {
                        let _e561 = local_6;
                        phi_9480_ = _e561;
                    } else {
                        let _e405 = local_3;
                        let _e407 = local_4;
                        phi_9480_ = mix(_e405, _e407, vec4(fract(f32())));
                    }
                    let _e410 = phi_9480_;
                    phi_9495_ = _e410;
                    if ((_e284 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e410.x, _e410.y, _e410.z, select(0f, 1f, ((i32((round((_e410.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e427 = phi_9495_;
                    phi_9496_ = _e427;
                    break;
                }
            }
            let _e429 = phi_9496_;
            let _e433 = global.member[_e66].member;
            let _e437 = global.member[_e66].member_3;
            let _e438 = _e429.xyz;
            let _e439 = _e248.xyz;
            let _e443 = fma((_e438 - _e439), vec3(_e437.w), _e439);
            let _e447 = fma((_e429.w - _e248.w), _e437.w, _e248.w);
            let _e449 = fma(2.0078433f, step(_e447, -0.50392157f), _e447);
            let _e451 = fma(-2.0078433f, step(1.5039216f, _e449), _e449);
            let _e454 = fma(2.0078433f, step(_e443.x, -0.50392157f), _e443.x);
            let _e459 = fma(2.0078433f, step(_e443.y, -0.50392157f), _e443.y);
            let _e464 = fma(2.0078433f, step(_e443.z, -0.50392157f), _e443.z);
            let _e472 = fma((vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e454), _e454), fma(-2.0078433f, step(1.5039216f, _e459), _e459), fma(-2.0078433f, step(1.5039216f, _e464), _e464), _e451).xyz - _e437.xyz), _e433.xyz, _e438);
            let _e474 = fma(_e451, _e433.w, 0f);
            let _e477 = fma(2.0078433f, step(_e472.x, -0.50392157f), _e472.x);
            let _e483 = fma(2.0078433f, step(_e472.y, -0.50392157f), _e472.y);
            let _e489 = fma(2.0078433f, step(_e472.z, -0.50392157f), _e472.z);
            let _e494 = fma(2.0078433f, step(_e474, -0.50392157f), _e474);
            let _e497 = clamp(fma(-2.0078433f, step(1.5039216f, _e494), _e494), 0f, 1f);
            let _e498 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e477), _e477), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e483), _e483), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e489), _e489), 0f, 1f), _e497);
            let _e503 = vec4<f32>(_e498.x, _e498.y, _e498.z, _e497);
            let _e507 = global_3.member[_e58].member_4;
            phi_11533_ = _e503;
            if (_e507 > 0u) {
                let _e528 = (f32(((_e507 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e503, vec4<f32>((f32(((_e507 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(8u)) & 255u)) * 0.003921569f), _e528), vec4(_e528));
            }
            let _e533 = phi_11533_;
            phi_11534_ = _e533;
            phi_11535_ = true;
            break;
        }
    }
    let _e535 = phi_11534_;
    let _e537 = phi_11535_;
    if !(_e537) {
        discard;
    }
    global_12 = _e535;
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
