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

    let _e57 = global_8;
    let _e58 = global_9;
    let _e59 = global_11;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e58);
            let _e63 = dpdy(_e58);
            let _e67 = global_3.member[_e59].member;
            if (_e57.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e72 = global_3.member[_e59].member_2;
            let _e76 = global_1.member[_e72].member_7;
            let _e80 = global_1.member[_e72].member_8;
            let _e84 = global_1.member[_e72].member_9;
            let _e88 = global_1.member[_e72].member_10;
            let _e89 = global_3.member[_e59].member_2;
            let _e93 = global_2.member[_e89].member;
            let _e97 = global_2.member[_e89].member_1;
            let _e101 = global_2.member[_e89].member_4;
            let _e105 = global_2.member[_e89].member_6;
            switch i32(0u) {
                default: {
                    let _e109 = (_e58 * 1f);
                    let _e111 = (_e109 * vec2<f32>(_e76, _e80));
                    phi_3800_ = _e111;
                    local_2 = _e109;
                    if !(((_e105 & 2u) != 0u)) {
                        phi_3800_ = (round((_e111 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e117 = phi_3800_;
                    phi_3806_ = _e117;
                    if ((_e105 & 32u) != 0u) {
                        phi_3806_ = (_e117 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e122 = phi_3806_;
                    let _e126 = fma(_e122, _e97, ((vec2<f32>(_e84, _e88) * _e93) * vec2<f32>(-0.25f, -0.25f)));
                    let _e128 = ((_e105 & 16u) != 0u);
                    if _e128 {
                        let _e129 = _e101.xy;
                        let _e131 = (_e129 / _e97);
                        let _e134 = textureSampleGrad(global_4, global_6, (_e126 / _e129), (_e62 / _e131), (_e63 / _e131));
                        phi_6595_ = _e134;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e137 = phi_3923_;
                        let _e139 = phi_3925_;
                        let _e141 = phi_3927_;
                        local = _e139;
                        local_1 = _e137;
                        local_5 = _e139;
                        if (_e141 < select(1u, 2u, _e128)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e145 = vec2<i32>(floor(_e126));
                            let _e147 = vec2<i32>(_e101.xy);
                            let _e148 = (vec2<i32>(1i, 1i) * _e147);
                            let _e151 = (((_e145 % _e148) + _e148) % _e148);
                            let _e153 = (_e148 - vec2<i32>(1i, 1i));
                            let _e155 = select((_e153 - _e151), _e151, (_e151 < _e147));
                            let _e159 = ((((_e145 + vec2<i32>(0i, 1i)) % _e148) + _e148) % _e148);
                            let _e162 = select((_e153 - _e159), _e159, (_e159 < _e147));
                            let _e166 = ((((_e145 + vec2<i32>(1i, 0i)) % _e148) + _e148) % _e148);
                            let _e169 = select((_e153 - _e166), _e166, (_e166 < _e147));
                            let _e173 = ((((_e145 + vec2<i32>(1i, 1i)) % _e148) + _e148) % _e148);
                            let _e176 = select((_e153 - _e173), _e173, (_e173 < _e147));
                            let _e181 = textureLoad(global_4, vec3<i32>(_e155.x, _e155.y, 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(_e162.x, _e162.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e169.x, _e169.y, 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(_e176.x, _e176.y, 0i).xy, 0i);
                            let _e198 = (_e126 - vec2<f32>(_e145));
                            let _e216 = mix((mix(_e181, _e191, vec4(_e198.x)) + ((_e186 - _e181) * _e198.y)), (mix(_e196, _e186, vec4((1f - _e198.x))) + ((_e191 - _e196) * (1f - _e198.y))), vec4(step(1f, (_e198.x + _e198.y))));
                            let _e217 = vec4((_e141 == 0u));
                            phi_3923_ = select(_e216, _e137, _e217);
                            phi_3925_ = select(_e139, _e216, _e217);
                            phi_3927_ = (_e141 + 1u);
                        }
                    }
                    if !(_e128) {
                        let _e547 = local_5;
                        phi_6579_ = _e547;
                    } else {
                        let _e225 = local;
                        let _e227 = local_1;
                        phi_6579_ = mix(_e225, _e227, vec4(fract(f32())));
                    }
                    let _e230 = phi_6579_;
                    phi_6594_ = _e230;
                    if ((_e105 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e230.x, _e230.y, _e230.z, select(0f, 1f, ((i32((round((_e230.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e247 = phi_6594_;
                    phi_6595_ = _e247;
                    break;
                }
            }
            let _e249 = phi_6595_;
            let _e250 = global_3.member[_e59].member_2;
            let _e251 = (_e250 + 1u);
            let _e255 = global_1.member[_e251].member_7;
            let _e259 = global_1.member[_e251].member_8;
            let _e263 = global_1.member[_e251].member_9;
            let _e267 = global_1.member[_e251].member_10;
            let _e268 = global_3.member[_e59].member_2;
            let _e269 = (_e268 + 1u);
            let _e273 = global_2.member[_e269].member;
            let _e277 = global_2.member[_e269].member_1;
            let _e281 = global_2.member[_e269].member_4;
            let _e285 = global_2.member[_e269].member_6;
            switch i32(0u) {
                default: {
                    let _e291 = local_2;
                    let _e292 = (_e291 * vec2<f32>(_e255, _e259));
                    phi_6695_ = _e292;
                    if !(((_e285 & 2u) != 0u)) {
                        phi_6695_ = (round((_e292 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e298 = phi_6695_;
                    phi_6708_ = _e298;
                    if ((_e285 & 32u) != 0u) {
                        phi_6708_ = (_e298 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e303 = phi_6708_;
                    let _e307 = fma(_e303, _e277, ((vec2<f32>(_e263, _e267) * _e273) * vec2<f32>(-0.25f, -0.25f)));
                    let _e309 = ((_e285 & 16u) != 0u);
                    if _e309 {
                        let _e310 = _e281.xy;
                        let _e312 = (_e310 / _e277);
                        let _e315 = textureSampleGrad(global_5, global_7, (_e307 / _e310), (_e62 / _e312), (_e63 / _e312));
                        phi_9496_ = _e315;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e318 = phi_6824_;
                        let _e320 = phi_6826_;
                        let _e322 = phi_6828_;
                        local_3 = _e320;
                        local_4 = _e318;
                        local_6 = _e320;
                        if (_e322 < select(1u, 2u, _e309)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e326 = vec2<i32>(floor(_e307));
                            let _e328 = vec2<i32>(_e281.xy);
                            let _e329 = (vec2<i32>(1i, 1i) * _e328);
                            let _e332 = (((_e326 % _e329) + _e329) % _e329);
                            let _e334 = (_e329 - vec2<i32>(1i, 1i));
                            let _e336 = select((_e334 - _e332), _e332, (_e332 < _e328));
                            let _e340 = ((((_e326 + vec2<i32>(0i, 1i)) % _e329) + _e329) % _e329);
                            let _e343 = select((_e334 - _e340), _e340, (_e340 < _e328));
                            let _e347 = ((((_e326 + vec2<i32>(1i, 0i)) % _e329) + _e329) % _e329);
                            let _e350 = select((_e334 - _e347), _e347, (_e347 < _e328));
                            let _e354 = ((((_e326 + vec2<i32>(1i, 1i)) % _e329) + _e329) % _e329);
                            let _e357 = select((_e334 - _e354), _e354, (_e354 < _e328));
                            let _e362 = textureLoad(global_5, vec3<i32>(_e336.x, _e336.y, 0i).xy, 0i);
                            let _e367 = textureLoad(global_5, vec3<i32>(_e343.x, _e343.y, 0i).xy, 0i);
                            let _e372 = textureLoad(global_5, vec3<i32>(_e350.x, _e350.y, 0i).xy, 0i);
                            let _e377 = textureLoad(global_5, vec3<i32>(_e357.x, _e357.y, 0i).xy, 0i);
                            let _e379 = (_e307 - vec2<f32>(_e326));
                            let _e397 = mix((mix(_e362, _e372, vec4(_e379.x)) + ((_e367 - _e362) * _e379.y)), (mix(_e377, _e367, vec4((1f - _e379.x))) + ((_e372 - _e377) * (1f - _e379.y))), vec4(step(1f, (_e379.x + _e379.y))));
                            let _e398 = vec4((_e322 == 0u));
                            phi_6824_ = select(_e397, _e318, _e398);
                            phi_6826_ = select(_e320, _e397, _e398);
                            phi_6828_ = (_e322 + 1u);
                        }
                    }
                    if !(_e309) {
                        let _e560 = local_6;
                        phi_9480_ = _e560;
                    } else {
                        let _e406 = local_3;
                        let _e408 = local_4;
                        phi_9480_ = mix(_e406, _e408, vec4(fract(f32())));
                    }
                    let _e411 = phi_9480_;
                    phi_9495_ = _e411;
                    if ((_e285 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e411.x, _e411.y, _e411.z, select(0f, 1f, ((i32((round((_e411.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e428 = phi_9495_;
                    phi_9496_ = _e428;
                    break;
                }
            }
            let _e430 = phi_9496_;
            let _e434 = global.member[_e67].member;
            let _e438 = global.member[_e67].member_3;
            let _e440 = _e249.xyz;
            let _e444 = fma((_e430.xyz - _e440), vec3(_e438.w), _e440);
            let _e448 = fma((_e430.w - _e249.w), _e438.w, _e249.w);
            let _e450 = fma(2.0078433f, step(_e448, -0.50392157f), _e448);
            let _e452 = fma(-2.0078433f, step(1.5039216f, _e450), _e450);
            let _e455 = fma(2.0078433f, step(_e444.x, -0.50392157f), _e444.x);
            let _e460 = fma(2.0078433f, step(_e444.y, -0.50392157f), _e444.y);
            let _e465 = fma(2.0078433f, step(_e444.z, -0.50392157f), _e444.z);
            let _e471 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e455), _e455), fma(-2.0078433f, step(1.5039216f, _e460), _e460), fma(-2.0078433f, step(1.5039216f, _e465), _e465), _e452).xyz, _e434.xyz, vec3<f32>(0f, 0f, 0f));
            let _e473 = fma(_e452, _e434.w, 0f);
            let _e476 = fma(2.0078433f, step(_e471.x, -0.50392157f), _e471.x);
            let _e482 = fma(2.0078433f, step(_e471.y, -0.50392157f), _e471.y);
            let _e488 = fma(2.0078433f, step(_e471.z, -0.50392157f), _e471.z);
            let _e493 = fma(2.0078433f, step(_e473, -0.50392157f), _e473);
            let _e496 = clamp(fma(-2.0078433f, step(1.5039216f, _e493), _e493), 0f, 1f);
            let _e497 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e476), _e476), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e482), _e482), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e488), _e488), 0f, 1f), _e496);
            let _e502 = vec4<f32>(_e497.x, _e497.y, _e497.z, _e496);
            let _e506 = global_3.member[_e59].member_4;
            phi_11533_ = _e502;
            if (_e506 > 0u) {
                let _e527 = (f32(((_e506 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e502, vec4<f32>((f32(((_e506 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(8u)) & 255u)) * 0.003921569f), _e527), vec4(_e527));
            }
            let _e532 = phi_11533_;
            phi_11534_ = _e532;
            phi_11535_ = true;
            break;
        }
    }
    let _e534 = phi_11534_;
    let _e536 = phi_11535_;
    if !(_e536) {
        discard;
    }
    global_12 = _e534;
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
