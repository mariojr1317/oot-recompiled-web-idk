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

    let _e61 = global_8;
    let _e62 = global_9;
    let _e63 = global_10;
    let _e64 = global_11;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e62);
            let _e68 = dpdy(_e62);
            let _e72 = global_3.member[_e64].member;
            if (_e61.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e77 = global_3.member[_e64].member_2;
            let _e81 = global_1.member[_e77].member_7;
            let _e85 = global_1.member[_e77].member_8;
            let _e89 = global_1.member[_e77].member_9;
            let _e93 = global_1.member[_e77].member_10;
            let _e94 = global_3.member[_e64].member_2;
            let _e98 = global_2.member[_e94].member;
            let _e102 = global_2.member[_e94].member_1;
            let _e106 = global_2.member[_e94].member_4;
            let _e110 = global_2.member[_e94].member_6;
            switch i32(0u) {
                default: {
                    let _e114 = (_e62 * 1f);
                    let _e116 = (_e114 * vec2<f32>(_e81, _e85));
                    phi_3800_ = _e116;
                    local_2 = _e114;
                    if !(((_e110 & 2u) != 0u)) {
                        phi_3800_ = (round((_e116 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e122 = phi_3800_;
                    phi_3806_ = _e122;
                    if ((_e110 & 32u) != 0u) {
                        phi_3806_ = (_e122 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e127 = phi_3806_;
                    let _e131 = fma(_e127, _e102, ((vec2<f32>(_e89, _e93) * _e98) * vec2<f32>(-0.25f, -0.25f)));
                    let _e133 = ((_e110 & 16u) != 0u);
                    if _e133 {
                        let _e134 = _e106.xy;
                        let _e136 = (_e134 / _e102);
                        let _e139 = textureSampleGrad(global_4, global_6, (_e131 / _e134), (_e67 / _e136), (_e68 / _e136));
                        phi_6595_ = _e139;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e142 = phi_3923_;
                        let _e144 = phi_3925_;
                        let _e146 = phi_3927_;
                        local = _e144;
                        local_1 = _e142;
                        local_5 = _e144;
                        if (_e146 < select(1u, 2u, _e133)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e150 = vec2<i32>(floor(_e131));
                            let _e152 = vec2<i32>(_e106.xy);
                            let _e153 = (vec2<i32>(2i, 1i) * _e152);
                            let _e156 = (((_e150 % _e153) + _e153) % _e153);
                            let _e158 = (_e153 - vec2<i32>(1i, 1i));
                            let _e164 = (_e152.y - 1i);
                            let _e166 = (_e150 + vec2<i32>(0i, 1i));
                            let _e169 = (((_e166 % _e153) + _e153) % _e153);
                            let _e176 = (_e150 + vec2<i32>(1i, 0i));
                            let _e179 = (((_e176 % _e153) + _e153) % _e153);
                            let _e186 = (_e150 + vec2<i32>(1i, 1i));
                            let _e189 = (((_e186 % _e153) + _e153) % _e153);
                            let _e198 = textureLoad(global_4, vec3<i32>(select((_e158 - _e156), _e156, (_e156 < _e152)).x, clamp(_e150.y, 0i, _e164), 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(select((_e158 - _e169), _e169, (_e169 < _e152)).x, clamp(_e166.y, 0i, _e164), 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(select((_e158 - _e179), _e179, (_e179 < _e152)).x, clamp(_e176.y, 0i, _e164), 0i).xy, 0i);
                            let _e207 = textureLoad(global_4, vec3<i32>(select((_e158 - _e189), _e189, (_e189 < _e152)).x, clamp(_e186.y, 0i, _e164), 0i).xy, 0i);
                            let _e209 = (_e131 - vec2<f32>(_e150));
                            let _e227 = mix((mix(_e198, _e204, vec4(_e209.x)) + ((_e201 - _e198) * _e209.y)), (mix(_e207, _e201, vec4((1f - _e209.x))) + ((_e204 - _e207) * (1f - _e209.y))), vec4(step(1f, (_e209.x + _e209.y))));
                            let _e228 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e227, _e142, _e228);
                            phi_3925_ = select(_e144, _e227, _e228);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e540 = local_5;
                        phi_6579_ = _e540;
                    } else {
                        let _e236 = local;
                        let _e238 = local_1;
                        phi_6579_ = mix(_e236, _e238, vec4(fract(f32())));
                    }
                    let _e241 = phi_6579_;
                    phi_6595_ = _e241;
                    break;
                }
            }
            let _e243 = phi_6595_;
            let _e244 = global_3.member[_e64].member_2;
            let _e245 = (_e244 + 1u);
            let _e249 = global_1.member[_e245].member_7;
            let _e253 = global_1.member[_e245].member_8;
            let _e257 = global_1.member[_e245].member_9;
            let _e261 = global_1.member[_e245].member_10;
            let _e262 = global_3.member[_e64].member_2;
            let _e263 = (_e262 + 1u);
            let _e267 = global_2.member[_e263].member;
            let _e271 = global_2.member[_e263].member_1;
            let _e275 = global_2.member[_e263].member_4;
            let _e279 = global_2.member[_e263].member_6;
            switch i32(0u) {
                default: {
                    let _e285 = local_2;
                    let _e286 = (_e285 * vec2<f32>(_e249, _e253));
                    phi_6695_ = _e286;
                    if !(((_e279 & 2u) != 0u)) {
                        phi_6695_ = (round((_e286 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e292 = phi_6695_;
                    phi_6708_ = _e292;
                    if ((_e279 & 32u) != 0u) {
                        phi_6708_ = (_e292 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e297 = phi_6708_;
                    let _e301 = fma(_e297, _e271, ((vec2<f32>(_e257, _e261) * _e267) * vec2<f32>(-0.25f, -0.25f)));
                    let _e303 = ((_e279 & 16u) != 0u);
                    if _e303 {
                        let _e304 = _e275.xy;
                        let _e306 = (_e304 / _e271);
                        let _e309 = textureSampleGrad(global_5, global_7, (_e301 / _e304), (_e67 / _e306), (_e68 / _e306));
                        phi_9496_ = _e309;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e312 = phi_6824_;
                        let _e314 = phi_6826_;
                        let _e316 = phi_6828_;
                        local_3 = _e314;
                        local_4 = _e312;
                        local_6 = _e314;
                        if (_e316 < select(1u, 2u, _e303)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e320 = vec2<i32>(floor(_e301));
                            let _e322 = vec2<i32>(_e275.xy);
                            let _e323 = (vec2<i32>(2i, 1i) * _e322);
                            let _e326 = (((_e320 % _e323) + _e323) % _e323);
                            let _e328 = (_e323 - vec2<i32>(1i, 1i));
                            let _e334 = (_e322.y - 1i);
                            let _e336 = (_e320 + vec2<i32>(0i, 1i));
                            let _e339 = (((_e336 % _e323) + _e323) % _e323);
                            let _e346 = (_e320 + vec2<i32>(1i, 0i));
                            let _e349 = (((_e346 % _e323) + _e323) % _e323);
                            let _e356 = (_e320 + vec2<i32>(1i, 1i));
                            let _e359 = (((_e356 % _e323) + _e323) % _e323);
                            let _e368 = textureLoad(global_5, vec3<i32>(select((_e328 - _e326), _e326, (_e326 < _e322)).x, clamp(_e320.y, 0i, _e334), 0i).xy, 0i);
                            let _e371 = textureLoad(global_5, vec3<i32>(select((_e328 - _e339), _e339, (_e339 < _e322)).x, clamp(_e336.y, 0i, _e334), 0i).xy, 0i);
                            let _e374 = textureLoad(global_5, vec3<i32>(select((_e328 - _e349), _e349, (_e349 < _e322)).x, clamp(_e346.y, 0i, _e334), 0i).xy, 0i);
                            let _e377 = textureLoad(global_5, vec3<i32>(select((_e328 - _e359), _e359, (_e359 < _e322)).x, clamp(_e356.y, 0i, _e334), 0i).xy, 0i);
                            let _e379 = (_e301 - vec2<f32>(_e320));
                            let _e397 = mix((mix(_e368, _e374, vec4(_e379.x)) + ((_e371 - _e368) * _e379.y)), (mix(_e377, _e371, vec4((1f - _e379.x))) + ((_e374 - _e377) * (1f - _e379.y))), vec4(step(1f, (_e379.x + _e379.y))));
                            let _e398 = vec4((_e316 == 0u));
                            phi_6824_ = select(_e397, _e312, _e398);
                            phi_6826_ = select(_e314, _e397, _e398);
                            phi_6828_ = (_e316 + 1u);
                        }
                    }
                    if !(_e303) {
                        let _e552 = local_6;
                        phi_9480_ = _e552;
                    } else {
                        let _e406 = local_3;
                        let _e408 = local_4;
                        phi_9480_ = mix(_e406, _e408, vec4(fract(f32())));
                    }
                    let _e411 = phi_9480_;
                    phi_9496_ = _e411;
                    break;
                }
            }
            let _e413 = phi_9496_;
            let _e417 = global.member[_e72].member;
            let _e421 = global.member[_e72].member_3;
            let _e423 = _e243.xyz;
            let _e427 = fma((_e413.xyz - _e423), vec3(_e421.w), _e423);
            let _e428 = fma(0f, 0f, 1f);
            let _e430 = fma(2.0078433f, step(_e428, -0.50392157f), _e428);
            let _e435 = fma(2.0078433f, step(_e427.x, -0.50392157f), _e427.x);
            let _e440 = fma(2.0078433f, step(_e427.y, -0.50392157f), _e427.y);
            let _e445 = fma(2.0078433f, step(_e427.z, -0.50392157f), _e427.z);
            let _e451 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e435), _e435), fma(-2.0078433f, step(1.5039216f, _e440), _e440), fma(-2.0078433f, step(1.5039216f, _e445), _e445), fma(-2.0078433f, step(1.5039216f, _e430), _e430)).xyz, _e417.xyz, vec3<f32>(0f, 0f, 0f));
            let _e454 = fma(2.0078433f, step(_e451.x, -0.50392157f), _e451.x);
            let _e460 = fma(2.0078433f, step(_e451.y, -0.50392157f), _e451.y);
            let _e466 = fma(2.0078433f, step(_e451.z, -0.50392157f), _e451.z);
            let _e474 = global.member[_e72].member_4;
            let _e485 = ((((_e474.xyz * _e63.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e454), _e454), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e460), _e460), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e466), _e466), 0f, 1f), f32()).xyz * (1f - _e63.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e489 = vec4<f32>(_e485.x, _e485.y, _e485.z, 1f);
            let _e495 = vec4<f32>(_e489.x, _e489.y, _e489.z, min(0.03137255f, 0.02745098f));
            let _e499 = global_3.member[_e64].member_4;
            phi_11533_ = _e495;
            if (_e499 > 0u) {
                let _e520 = (f32(((_e499 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e495, vec4<f32>((f32(((_e499 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e499 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e499 >> u32(8u)) & 255u)) * 0.003921569f), _e520), vec4(_e520));
            }
            let _e525 = phi_11533_;
            phi_11534_ = _e525;
            phi_11535_ = true;
            break;
        }
    }
    let _e527 = phi_11534_;
    let _e529 = phi_11535_;
    if !(_e529) {
        discard;
    }
    global_12 = _e527;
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
