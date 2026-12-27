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
                            let _e155 = (_e152.x - 1i);
                            let _e159 = (_e152.y - 1i);
                            let _e161 = (_e150 + vec2<i32>(0i, 1i));
                            let _e166 = (_e150 + vec2<i32>(1i, 0i));
                            let _e171 = (_e150 + vec2<i32>(1i, 1i));
                            let _e178 = textureLoad(global_4, vec3<i32>(clamp(_e150.x, 0i, _e155), clamp(_e150.y, 0i, _e159), 0i).xy, 0i);
                            let _e181 = textureLoad(global_4, vec3<i32>(clamp(_e161.x, 0i, _e155), clamp(_e161.y, 0i, _e159), 0i).xy, 0i);
                            let _e184 = textureLoad(global_4, vec3<i32>(clamp(_e166.x, 0i, _e155), clamp(_e166.y, 0i, _e159), 0i).xy, 0i);
                            let _e187 = textureLoad(global_4, vec3<i32>(clamp(_e171.x, 0i, _e155), clamp(_e171.y, 0i, _e159), 0i).xy, 0i);
                            let _e189 = (_e131 - vec2<f32>(_e150));
                            let _e207 = mix((mix(_e178, _e184, vec4(_e189.x)) + ((_e181 - _e178) * _e189.y)), (mix(_e187, _e181, vec4((1f - _e189.x))) + ((_e184 - _e187) * (1f - _e189.y))), vec4(step(1f, (_e189.x + _e189.y))));
                            let _e208 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e207, _e142, _e208);
                            phi_3925_ = select(_e144, _e207, _e208);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e546 = local_5;
                        phi_6579_ = _e546;
                    } else {
                        let _e216 = local;
                        let _e218 = local_1;
                        phi_6579_ = mix(_e216, _e218, vec4(fract(f32())));
                    }
                    let _e221 = phi_6579_;
                    phi_6594_ = _e221;
                    if ((_e110 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e221.x, _e221.y, _e221.z, select(0f, 1f, ((i32((round((_e221.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e238 = phi_6594_;
                    phi_6595_ = _e238;
                    break;
                }
            }
            let _e240 = phi_6595_;
            let _e241 = global_3.member[_e64].member_2;
            let _e242 = (_e241 + 1u);
            let _e246 = global_1.member[_e242].member_7;
            let _e250 = global_1.member[_e242].member_8;
            let _e254 = global_1.member[_e242].member_9;
            let _e258 = global_1.member[_e242].member_10;
            let _e259 = global_3.member[_e64].member_2;
            let _e260 = (_e259 + 1u);
            let _e264 = global_2.member[_e260].member;
            let _e268 = global_2.member[_e260].member_1;
            let _e272 = global_2.member[_e260].member_4;
            let _e276 = global_2.member[_e260].member_6;
            switch i32(0u) {
                default: {
                    let _e282 = local_2;
                    let _e283 = (_e282 * vec2<f32>(_e246, _e250));
                    phi_6695_ = _e283;
                    if !(((_e276 & 2u) != 0u)) {
                        phi_6695_ = (round((_e283 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e289 = phi_6695_;
                    phi_6708_ = _e289;
                    if ((_e276 & 32u) != 0u) {
                        phi_6708_ = (_e289 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e294 = phi_6708_;
                    let _e298 = fma(_e294, _e268, ((vec2<f32>(_e254, _e258) * _e264) * vec2<f32>(-0.25f, -0.25f)));
                    let _e300 = ((_e276 & 16u) != 0u);
                    if _e300 {
                        let _e301 = _e272.xy;
                        let _e303 = (_e301 / _e268);
                        let _e306 = textureSampleGrad(global_5, global_7, (_e298 / _e301), (_e67 / _e303), (_e68 / _e303));
                        phi_9496_ = _e306;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e309 = phi_6824_;
                        let _e311 = phi_6826_;
                        let _e313 = phi_6828_;
                        local_3 = _e311;
                        local_4 = _e309;
                        local_6 = _e311;
                        if (_e313 < select(1u, 2u, _e300)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e317 = vec2<i32>(floor(_e298));
                            let _e319 = vec2<i32>(_e272.xy);
                            let _e322 = (_e319.x - 1i);
                            let _e326 = (_e319.y - 1i);
                            let _e328 = (_e317 + vec2<i32>(0i, 1i));
                            let _e333 = (_e317 + vec2<i32>(1i, 0i));
                            let _e338 = (_e317 + vec2<i32>(1i, 1i));
                            let _e345 = textureLoad(global_5, vec3<i32>(clamp(_e317.x, 0i, _e322), clamp(_e317.y, 0i, _e326), 0i).xy, 0i);
                            let _e348 = textureLoad(global_5, vec3<i32>(clamp(_e328.x, 0i, _e322), clamp(_e328.y, 0i, _e326), 0i).xy, 0i);
                            let _e351 = textureLoad(global_5, vec3<i32>(clamp(_e333.x, 0i, _e322), clamp(_e333.y, 0i, _e326), 0i).xy, 0i);
                            let _e354 = textureLoad(global_5, vec3<i32>(clamp(_e338.x, 0i, _e322), clamp(_e338.y, 0i, _e326), 0i).xy, 0i);
                            let _e356 = (_e298 - vec2<f32>(_e317));
                            let _e374 = mix((mix(_e345, _e351, vec4(_e356.x)) + ((_e348 - _e345) * _e356.y)), (mix(_e354, _e348, vec4((1f - _e356.x))) + ((_e351 - _e354) * (1f - _e356.y))), vec4(step(1f, (_e356.x + _e356.y))));
                            let _e375 = vec4((_e313 == 0u));
                            phi_6824_ = select(_e374, _e309, _e375);
                            phi_6826_ = select(_e311, _e374, _e375);
                            phi_6828_ = (_e313 + 1u);
                        }
                    }
                    if !(_e300) {
                        let _e559 = local_6;
                        phi_9480_ = _e559;
                    } else {
                        let _e383 = local_3;
                        let _e385 = local_4;
                        phi_9480_ = mix(_e383, _e385, vec4(fract(f32())));
                    }
                    let _e388 = phi_9480_;
                    phi_9495_ = _e388;
                    if ((_e276 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e388.x, _e388.y, _e388.z, select(0f, 1f, ((i32((round((_e388.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e405 = phi_9495_;
                    phi_9496_ = _e405;
                    break;
                }
            }
            let _e407 = phi_9496_;
            let _e411 = global.member[_e72].member_3;
            let _e416 = global.member[_e72].member_1[0i];
            let _e418 = _e240.xyz;
            let _e422 = fma((_e407.xyz - _e418), vec3(_e411.w), _e418);
            let _e426 = fma((_e407.w - _e240.w), _e411.w, _e240.w);
            let _e428 = fma(2.0078433f, step(_e426, -0.50392157f), _e426);
            let _e430 = fma(-2.0078433f, step(1.5039216f, _e428), _e428);
            let _e433 = fma(2.0078433f, step(_e422.x, -0.50392157f), _e422.x);
            let _e438 = fma(2.0078433f, step(_e422.y, -0.50392157f), _e422.y);
            let _e443 = fma(2.0078433f, step(_e422.z, -0.50392157f), _e422.z);
            let _e449 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e433), _e433), fma(-2.0078433f, step(1.5039216f, _e438), _e438), fma(-2.0078433f, step(1.5039216f, _e443), _e443), _e430).xyz, _e63.xyz, vec3<f32>(0f, 0f, 0f));
            let _e450 = fma(_e240.w, _e416, _e430);
            let _e453 = fma(2.0078433f, step(_e449.x, -0.50392157f), _e449.x);
            let _e459 = fma(2.0078433f, step(_e449.y, -0.50392157f), _e449.y);
            let _e465 = fma(2.0078433f, step(_e449.z, -0.50392157f), _e449.z);
            let _e470 = fma(2.0078433f, step(_e450, -0.50392157f), _e450);
            let _e475 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e470), _e470), 0f, 1f));
            if (_e475 < 0.003921569f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e480 = global.member[_e72].member_4;
            let _e491 = ((((_e480.xyz * _e63.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e453), _e453), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e459), _e459), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e465), _e465), 0f, 1f), _e470).xyz * (1f - _e63.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e495 = vec4<f32>(_e491.x, _e491.y, _e491.z, 1f);
            let _e501 = vec4<f32>(_e495.x, _e495.y, _e495.z, min(_e475, 0.02745098f));
            let _e505 = global_3.member[_e64].member_4;
            phi_11533_ = _e501;
            if (_e505 > 0u) {
                let _e526 = (f32(((_e505 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e501, vec4<f32>((f32(((_e505 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e505 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e505 >> u32(8u)) & 255u)) * 0.003921569f), _e526), vec4(_e526));
            }
            let _e531 = phi_11533_;
            phi_11534_ = _e531;
            phi_11535_ = true;
            break;
        }
    }
    let _e533 = phi_11534_;
    let _e535 = phi_11535_;
    if !(_e535) {
        discard;
    }
    global_12 = _e533;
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
