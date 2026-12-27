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
    var phi_692_: vec2<f32>;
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

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_11;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_9;
            let _e79 = global_3.member[_e62].member_10;
            let _e83 = global_3.member[_e62].member_11;
            let _e87 = global_3.member[_e62].member_12;
            phi_692_ = _e61;
            if (_e83 >= _e75) {
                phi_692_ = clamp(_e61, vec2<f32>(_e75, _e79), vec2<f32>(_e83, _e87));
            }
            let _e93 = phi_692_;
            let _e97 = global_3.member[_e62].member_2;
            let _e101 = global_1.member[_e97].member_7;
            let _e105 = global_1.member[_e97].member_8;
            let _e109 = global_1.member[_e97].member_9;
            let _e113 = global_1.member[_e97].member_10;
            let _e114 = global_3.member[_e62].member_2;
            let _e118 = global_2.member[_e114].member;
            let _e122 = global_2.member[_e114].member_1;
            let _e126 = global_2.member[_e114].member_4;
            let _e130 = global_2.member[_e114].member_6;
            switch i32(0u) {
                default: {
                    let _e134 = (_e93 * 1f);
                    let _e136 = (_e134 * vec2<f32>(_e101, _e105));
                    phi_3800_ = _e136;
                    local_2 = _e134;
                    if !(((_e130 & 2u) != 0u)) {
                        phi_3800_ = (round((_e136 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e142 = phi_3800_;
                    phi_3806_ = _e142;
                    if ((_e130 & 32u) != 0u) {
                        phi_3806_ = (_e142 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e147 = phi_3806_;
                    let _e151 = fma(_e147, _e122, ((vec2<f32>(_e109, _e113) * _e118) * vec2<f32>(-0.25f, -0.25f)));
                    let _e153 = ((_e130 & 16u) != 0u);
                    if _e153 {
                        let _e154 = _e126.xy;
                        let _e156 = (_e154 / _e122);
                        let _e159 = textureSampleGrad(global_4, global_6, (_e151 / _e154), (_e65 / _e156), (_e66 / _e156));
                        phi_6595_ = _e159;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e162 = phi_3923_;
                        let _e164 = phi_3925_;
                        let _e166 = phi_3927_;
                        local = _e164;
                        local_1 = _e162;
                        local_5 = _e164;
                        if (_e166 < select(1u, 2u, _e153)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e170 = vec2<i32>(floor(_e151));
                            let _e172 = vec2<i32>(_e126.xy);
                            let _e173 = (vec2<i32>(1i, 1i) * _e172);
                            let _e176 = (((_e170 % _e173) + _e173) % _e173);
                            let _e178 = (_e173 - vec2<i32>(1i, 1i));
                            let _e180 = select((_e178 - _e176), _e176, (_e176 < _e172));
                            let _e184 = ((((_e170 + vec2<i32>(0i, 1i)) % _e173) + _e173) % _e173);
                            let _e187 = select((_e178 - _e184), _e184, (_e184 < _e172));
                            let _e191 = ((((_e170 + vec2<i32>(1i, 0i)) % _e173) + _e173) % _e173);
                            let _e194 = select((_e178 - _e191), _e191, (_e191 < _e172));
                            let _e198 = ((((_e170 + vec2<i32>(1i, 1i)) % _e173) + _e173) % _e173);
                            let _e201 = select((_e178 - _e198), _e198, (_e198 < _e172));
                            let _e206 = textureLoad(global_4, vec3<i32>(_e180.x, _e180.y, 0i).xy, 0i);
                            let _e211 = textureLoad(global_4, vec3<i32>(_e187.x, _e187.y, 0i).xy, 0i);
                            let _e216 = textureLoad(global_4, vec3<i32>(_e194.x, _e194.y, 0i).xy, 0i);
                            let _e221 = textureLoad(global_4, vec3<i32>(_e201.x, _e201.y, 0i).xy, 0i);
                            let _e223 = (_e151 - vec2<f32>(_e170));
                            let _e241 = mix((mix(_e206, _e216, vec4(_e223.x)) + ((_e211 - _e206) * _e223.y)), (mix(_e221, _e211, vec4((1f - _e223.x))) + ((_e216 - _e221) * (1f - _e223.y))), vec4(step(1f, (_e223.x + _e223.y))));
                            let _e242 = vec4((_e166 == 0u));
                            phi_3923_ = select(_e241, _e162, _e242);
                            phi_3925_ = select(_e164, _e241, _e242);
                            phi_3927_ = (_e166 + 1u);
                        }
                    }
                    if !(_e153) {
                        let _e587 = local_5;
                        phi_6579_ = _e587;
                    } else {
                        let _e250 = local;
                        let _e252 = local_1;
                        phi_6579_ = mix(_e250, _e252, vec4(fract(f32())));
                    }
                    let _e255 = phi_6579_;
                    phi_6594_ = _e255;
                    if ((_e130 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e255.x, _e255.y, _e255.z, select(0f, 1f, ((i32((round((_e255.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e272 = phi_6594_;
                    phi_6595_ = _e272;
                    break;
                }
            }
            let _e274 = phi_6595_;
            let _e275 = global_3.member[_e62].member_2;
            let _e276 = (_e275 + 1u);
            let _e280 = global_1.member[_e276].member_7;
            let _e284 = global_1.member[_e276].member_8;
            let _e288 = global_1.member[_e276].member_9;
            let _e292 = global_1.member[_e276].member_10;
            let _e293 = global_3.member[_e62].member_2;
            let _e294 = (_e293 + 1u);
            let _e298 = global_2.member[_e294].member;
            let _e302 = global_2.member[_e294].member_1;
            let _e306 = global_2.member[_e294].member_4;
            let _e310 = global_2.member[_e294].member_6;
            switch i32(0u) {
                default: {
                    let _e316 = local_2;
                    let _e317 = (_e316 * vec2<f32>(_e280, _e284));
                    phi_6695_ = _e317;
                    if !(((_e310 & 2u) != 0u)) {
                        phi_6695_ = (round((_e317 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e323 = phi_6695_;
                    phi_6708_ = _e323;
                    if ((_e310 & 32u) != 0u) {
                        phi_6708_ = (_e323 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e328 = phi_6708_;
                    let _e332 = fma(_e328, _e302, ((vec2<f32>(_e288, _e292) * _e298) * vec2<f32>(-0.25f, -0.25f)));
                    let _e334 = ((_e310 & 16u) != 0u);
                    if _e334 {
                        let _e335 = _e306.xy;
                        let _e337 = (_e335 / _e302);
                        let _e340 = textureSampleGrad(global_5, global_7, (_e332 / _e335), (_e65 / _e337), (_e66 / _e337));
                        phi_9496_ = _e340;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e343 = phi_6824_;
                        let _e345 = phi_6826_;
                        let _e347 = phi_6828_;
                        local_3 = _e345;
                        local_4 = _e343;
                        local_6 = _e345;
                        if (_e347 < select(1u, 2u, _e334)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e351 = vec2<i32>(floor(_e332));
                            let _e353 = vec2<i32>(_e306.xy);
                            let _e354 = (vec2<i32>(1i, 1i) * _e353);
                            let _e357 = (((_e351 % _e354) + _e354) % _e354);
                            let _e359 = (_e354 - vec2<i32>(1i, 1i));
                            let _e361 = select((_e359 - _e357), _e357, (_e357 < _e353));
                            let _e365 = ((((_e351 + vec2<i32>(0i, 1i)) % _e354) + _e354) % _e354);
                            let _e368 = select((_e359 - _e365), _e365, (_e365 < _e353));
                            let _e372 = ((((_e351 + vec2<i32>(1i, 0i)) % _e354) + _e354) % _e354);
                            let _e375 = select((_e359 - _e372), _e372, (_e372 < _e353));
                            let _e379 = ((((_e351 + vec2<i32>(1i, 1i)) % _e354) + _e354) % _e354);
                            let _e382 = select((_e359 - _e379), _e379, (_e379 < _e353));
                            let _e387 = textureLoad(global_5, vec3<i32>(_e361.x, _e361.y, 0i).xy, 0i);
                            let _e392 = textureLoad(global_5, vec3<i32>(_e368.x, _e368.y, 0i).xy, 0i);
                            let _e397 = textureLoad(global_5, vec3<i32>(_e375.x, _e375.y, 0i).xy, 0i);
                            let _e402 = textureLoad(global_5, vec3<i32>(_e382.x, _e382.y, 0i).xy, 0i);
                            let _e404 = (_e332 - vec2<f32>(_e351));
                            let _e422 = mix((mix(_e387, _e397, vec4(_e404.x)) + ((_e392 - _e387) * _e404.y)), (mix(_e402, _e392, vec4((1f - _e404.x))) + ((_e397 - _e402) * (1f - _e404.y))), vec4(step(1f, (_e404.x + _e404.y))));
                            let _e423 = vec4((_e347 == 0u));
                            phi_6824_ = select(_e422, _e343, _e423);
                            phi_6826_ = select(_e345, _e422, _e423);
                            phi_6828_ = (_e347 + 1u);
                        }
                    }
                    if !(_e334) {
                        let _e600 = local_6;
                        phi_9480_ = _e600;
                    } else {
                        let _e431 = local_3;
                        let _e433 = local_4;
                        phi_9480_ = mix(_e431, _e433, vec4(fract(f32())));
                    }
                    let _e436 = phi_9480_;
                    phi_9495_ = _e436;
                    if ((_e310 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e436.x, _e436.y, _e436.z, select(0f, 1f, ((i32((round((_e436.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e453 = phi_9495_;
                    phi_9496_ = _e453;
                    break;
                }
            }
            let _e455 = phi_9496_;
            let _e459 = global.member[_e70].member;
            let _e463 = global.member[_e70].member_3;
            let _e468 = global.member[_e70].member_1[0i];
            let _e470 = _e274.xyz;
            let _e473 = fma((_e455.xyz - _e470), vec3(_e468), _e470);
            let _e478 = fma((_e455.w - _e274.w), _e463.w, _e274.w);
            let _e480 = fma(2.0078433f, step(_e478, -0.50392157f), _e478);
            let _e482 = fma(-2.0078433f, step(1.5039216f, _e480), _e480);
            let _e485 = fma(2.0078433f, step(_e473.x, -1.0039216f), _e473.x);
            let _e490 = fma(2.0078433f, step(_e473.y, -1.0039216f), _e473.y);
            let _e495 = fma(2.0078433f, step(_e473.z, -1.0039216f), _e473.z);
            let _e500 = _e463.xyz;
            let _e503 = fma((_e459.xyz - _e500), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e485), _e485), fma(-2.0078433f, step(1.0039216f, _e490), _e490), fma(-2.0078433f, step(1.0039216f, _e495), _e495), _e482).xyz, _e500);
            let _e505 = fma(_e482, _e459.w, 0f);
            let _e508 = fma(2.0078433f, step(_e503.x, -0.50392157f), _e503.x);
            let _e514 = fma(2.0078433f, step(_e503.y, -0.50392157f), _e503.y);
            let _e520 = fma(2.0078433f, step(_e503.z, -0.50392157f), _e503.z);
            let _e525 = fma(2.0078433f, step(_e505, -0.50392157f), _e505);
            let _e528 = clamp(fma(-2.0078433f, step(1.5039216f, _e525), _e525), 0f, 1f);
            let _e534 = global.member[_e70].member_5[3i];
            if (clamp(_e482, 0f, 1f) < _e534) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e536 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e508), _e508), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e514), _e514), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e520), _e520), 0f, 1f), _e528);
            let _e541 = vec4<f32>(_e536.x, _e536.y, _e536.z, _e528);
            let _e545 = global_3.member[_e62].member_4;
            phi_11533_ = _e541;
            if (_e545 > 0u) {
                let _e566 = (f32(((_e545 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e541, vec4<f32>((f32(((_e545 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e545 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e545 >> u32(8u)) & 255u)) * 0.003921569f), _e566), vec4(_e566));
            }
            let _e571 = phi_11533_;
            phi_11534_ = _e571;
            phi_11535_ = true;
            break;
        }
    }
    let _e573 = phi_11534_;
    let _e575 = phi_11535_;
    if !(_e575) {
        discard;
    }
    global_12 = _e573;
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
