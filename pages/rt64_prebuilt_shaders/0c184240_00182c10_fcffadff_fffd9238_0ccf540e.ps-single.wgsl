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
                            let _e150 = (_e147.x - 1i);
                            let _e154 = (_e147.y - 1i);
                            let _e156 = (_e145 + vec2<i32>(0i, 1i));
                            let _e161 = (_e145 + vec2<i32>(1i, 0i));
                            let _e166 = (_e145 + vec2<i32>(1i, 1i));
                            let _e173 = textureLoad(global_4, vec3<i32>(clamp(_e145.x, 0i, _e150), clamp(_e145.y, 0i, _e154), 0i).xy, 0i);
                            let _e176 = textureLoad(global_4, vec3<i32>(clamp(_e156.x, 0i, _e150), clamp(_e156.y, 0i, _e154), 0i).xy, 0i);
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e161.x, 0i, _e150), clamp(_e161.y, 0i, _e154), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e166.x, 0i, _e150), clamp(_e166.y, 0i, _e154), 0i).xy, 0i);
                            let _e184 = (_e126 - vec2<f32>(_e145));
                            let _e202 = mix((mix(_e173, _e179, vec4(_e184.x)) + ((_e176 - _e173) * _e184.y)), (mix(_e182, _e176, vec4((1f - _e184.x))) + ((_e179 - _e182) * (1f - _e184.y))), vec4(step(1f, (_e184.x + _e184.y))));
                            let _e203 = vec4((_e141 == 0u));
                            phi_3923_ = select(_e202, _e137, _e203);
                            phi_3925_ = select(_e139, _e202, _e203);
                            phi_3927_ = (_e141 + 1u);
                        }
                    }
                    if !(_e128) {
                        let _e514 = local_5;
                        phi_6579_ = _e514;
                    } else {
                        let _e211 = local;
                        let _e213 = local_1;
                        phi_6579_ = mix(_e211, _e213, vec4(fract(f32())));
                    }
                    let _e216 = phi_6579_;
                    phi_6594_ = _e216;
                    if ((_e105 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e216.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e233 = phi_6594_;
                    phi_6595_ = _e233;
                    break;
                }
            }
            let _e235 = phi_6595_;
            let _e236 = global_3.member[_e59].member_2;
            let _e237 = (_e236 + 1u);
            let _e241 = global_1.member[_e237].member_7;
            let _e245 = global_1.member[_e237].member_8;
            let _e249 = global_1.member[_e237].member_9;
            let _e253 = global_1.member[_e237].member_10;
            let _e254 = global_3.member[_e59].member_2;
            let _e255 = (_e254 + 1u);
            let _e259 = global_2.member[_e255].member;
            let _e263 = global_2.member[_e255].member_1;
            let _e267 = global_2.member[_e255].member_4;
            let _e271 = global_2.member[_e255].member_6;
            switch i32(0u) {
                default: {
                    let _e277 = local_2;
                    let _e278 = (_e277 * vec2<f32>(_e241, _e245));
                    phi_6695_ = _e278;
                    if !(((_e271 & 2u) != 0u)) {
                        phi_6695_ = (round((_e278 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e284 = phi_6695_;
                    phi_6708_ = _e284;
                    if ((_e271 & 32u) != 0u) {
                        phi_6708_ = (_e284 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e289 = phi_6708_;
                    let _e293 = fma(_e289, _e263, ((vec2<f32>(_e249, _e253) * _e259) * vec2<f32>(-0.25f, -0.25f)));
                    let _e295 = ((_e271 & 16u) != 0u);
                    if _e295 {
                        let _e296 = _e267.xy;
                        let _e298 = (_e296 / _e263);
                        let _e301 = textureSampleGrad(global_5, global_7, (_e293 / _e296), (_e62 / _e298), (_e63 / _e298));
                        phi_9496_ = _e301;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e304 = phi_6824_;
                        let _e306 = phi_6826_;
                        let _e308 = phi_6828_;
                        local_3 = _e306;
                        local_4 = _e304;
                        local_6 = _e306;
                        if (_e308 < select(1u, 2u, _e295)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e312 = vec2<i32>(floor(_e293));
                            let _e314 = vec2<i32>(_e267.xy);
                            let _e317 = (_e314.x - 1i);
                            let _e321 = (_e314.y - 1i);
                            let _e323 = (_e312 + vec2<i32>(0i, 1i));
                            let _e328 = (_e312 + vec2<i32>(1i, 0i));
                            let _e333 = (_e312 + vec2<i32>(1i, 1i));
                            let _e340 = textureLoad(global_5, vec3<i32>(clamp(_e312.x, 0i, _e317), clamp(_e312.y, 0i, _e321), 0i).xy, 0i);
                            let _e343 = textureLoad(global_5, vec3<i32>(clamp(_e323.x, 0i, _e317), clamp(_e323.y, 0i, _e321), 0i).xy, 0i);
                            let _e346 = textureLoad(global_5, vec3<i32>(clamp(_e328.x, 0i, _e317), clamp(_e328.y, 0i, _e321), 0i).xy, 0i);
                            let _e349 = textureLoad(global_5, vec3<i32>(clamp(_e333.x, 0i, _e317), clamp(_e333.y, 0i, _e321), 0i).xy, 0i);
                            let _e351 = (_e293 - vec2<f32>(_e312));
                            let _e369 = mix((mix(_e340, _e346, vec4(_e351.x)) + ((_e343 - _e340) * _e351.y)), (mix(_e349, _e343, vec4((1f - _e351.x))) + ((_e346 - _e349) * (1f - _e351.y))), vec4(step(1f, (_e351.x + _e351.y))));
                            let _e370 = vec4((_e308 == 0u));
                            phi_6824_ = select(_e369, _e304, _e370);
                            phi_6826_ = select(_e306, _e369, _e370);
                            phi_6828_ = (_e308 + 1u);
                        }
                    }
                    if !(_e295) {
                        let _e527 = local_6;
                        phi_9480_ = _e527;
                    } else {
                        let _e378 = local_3;
                        let _e380 = local_4;
                        phi_9480_ = mix(_e378, _e380, vec4(fract(f32())));
                    }
                    let _e383 = phi_9480_;
                    phi_9495_ = _e383;
                    if ((_e271 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e383.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e400 = phi_9495_;
                    phi_9496_ = _e400;
                    break;
                }
            }
            let _e402 = phi_9496_;
            let _e406 = global.member[_e67].member;
            let _e411 = global.member[_e67].member_1[0i];
            let _e413 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e406.xyz);
            let _e417 = fma((_e402.w - _e235.w), _e411, _e235.w);
            let _e419 = fma(2.0078433f, step(_e417, -0.50392157f), _e417);
            let _e421 = fma(-2.0078433f, step(1.5039216f, _e419), _e419);
            let _e424 = fma(2.0078433f, step(_e413.x, -0.50392157f), _e413.x);
            let _e429 = fma(2.0078433f, step(_e413.y, -0.50392157f), _e413.y);
            let _e434 = fma(2.0078433f, step(_e413.z, -0.50392157f), _e413.z);
            let _e439 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e424), _e424), fma(-2.0078433f, step(1.5039216f, _e429), _e429), fma(-2.0078433f, step(1.5039216f, _e434), _e434), _e421).xyz);
            let _e440 = fma(0f, 0f, _e421);
            let _e443 = fma(2.0078433f, step(_e439.x, -0.50392157f), _e439.x);
            let _e449 = fma(2.0078433f, step(_e439.y, -0.50392157f), _e439.y);
            let _e455 = fma(2.0078433f, step(_e439.z, -0.50392157f), _e439.z);
            let _e460 = fma(2.0078433f, step(_e440, -0.50392157f), _e440);
            let _e463 = clamp(fma(-2.0078433f, step(1.5039216f, _e460), _e460), 0f, 1f);
            let _e464 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e443), _e443), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e449), _e449), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e455), _e455), 0f, 1f), _e463);
            let _e469 = vec4<f32>(_e464.x, _e464.y, _e464.z, _e463);
            let _e473 = global_3.member[_e59].member_4;
            phi_11533_ = _e469;
            if (_e473 > 0u) {
                let _e494 = (f32(((_e473 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e469, vec4<f32>((f32(((_e473 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e473 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e473 >> u32(8u)) & 255u)) * 0.003921569f), _e494), vec4(_e494));
            }
            let _e499 = phi_11533_;
            phi_11534_ = _e499;
            phi_11535_ = true;
            break;
        }
    }
    let _e501 = phi_11534_;
    let _e503 = phi_11535_;
    if !(_e503) {
        discard;
    }
    global_12 = _e501;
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
