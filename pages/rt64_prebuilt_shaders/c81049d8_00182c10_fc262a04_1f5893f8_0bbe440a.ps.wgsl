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
                            let _e164 = (_e153.x - 1i);
                            let _e167 = (_e151 + vec2<i32>(0i, 1i));
                            let _e170 = (((_e167 % _e154) + _e154) % _e154);
                            let _e177 = (_e151 + vec2<i32>(1i, 0i));
                            let _e180 = (((_e177 % _e154) + _e154) % _e154);
                            let _e187 = (_e151 + vec2<i32>(1i, 1i));
                            let _e190 = (((_e187 % _e154) + _e154) % _e154);
                            let _e199 = textureLoad(global_4, vec3<i32>(clamp(_e151.x, 0i, _e164), select((_e159 - _e157), _e157, (_e157 < _e153)).y, 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e164), select((_e159 - _e170), _e170, (_e170 < _e153)).y, 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(clamp(_e177.x, 0i, _e164), select((_e159 - _e180), _e180, (_e180 < _e153)).y, 0i).xy, 0i);
                            let _e208 = textureLoad(global_4, vec3<i32>(clamp(_e187.x, 0i, _e164), select((_e159 - _e190), _e190, (_e190 < _e153)).y, 0i).xy, 0i);
                            let _e210 = (_e132 - vec2<f32>(_e151));
                            let _e228 = mix((mix(_e199, _e205, vec4(_e210.x)) + ((_e202 - _e199) * _e210.y)), (mix(_e208, _e202, vec4((1f - _e210.x))) + ((_e205 - _e208) * (1f - _e210.y))), vec4(step(1f, (_e210.x + _e210.y))));
                            let _e229 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e228, _e143, _e229);
                            phi_3925_ = select(_e145, _e228, _e229);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e591 = local_5;
                        phi_6579_ = _e591;
                    } else {
                        let _e237 = local;
                        let _e239 = local_1;
                        phi_6579_ = mix(_e237, _e239, vec4(fract(f32())));
                    }
                    let _e242 = phi_6579_;
                    phi_6594_ = _e242;
                    if ((_e111 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e242.x, _e242.y, _e242.z, select(0f, 1f, ((i32((round((_e242.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e259 = phi_6594_;
                    phi_6595_ = _e259;
                    break;
                }
            }
            let _e261 = phi_6595_;
            let _e262 = global_3.member[_e65].member_2;
            let _e263 = (_e262 + 1u);
            let _e267 = global_1.member[_e263].member_7;
            let _e271 = global_1.member[_e263].member_8;
            let _e275 = global_1.member[_e263].member_9;
            let _e279 = global_1.member[_e263].member_10;
            let _e280 = global_3.member[_e65].member_2;
            let _e281 = (_e280 + 1u);
            let _e285 = global_2.member[_e281].member;
            let _e289 = global_2.member[_e281].member_1;
            let _e293 = global_2.member[_e281].member_4;
            let _e297 = global_2.member[_e281].member_6;
            switch i32(0u) {
                default: {
                    let _e303 = local_2;
                    let _e304 = (_e303 * vec2<f32>(_e267, _e271));
                    phi_6695_ = _e304;
                    if !(((_e297 & 2u) != 0u)) {
                        phi_6695_ = (round((_e304 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e310 = phi_6695_;
                    phi_6708_ = _e310;
                    if ((_e297 & 32u) != 0u) {
                        phi_6708_ = (_e310 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e315 = phi_6708_;
                    let _e319 = fma(_e315, _e289, ((vec2<f32>(_e275, _e279) * _e285) * vec2<f32>(-0.25f, -0.25f)));
                    let _e321 = ((_e297 & 16u) != 0u);
                    if _e321 {
                        let _e322 = _e293.xy;
                        let _e324 = (_e322 / _e289);
                        let _e327 = textureSampleGrad(global_5, global_7, (_e319 / _e322), (_e68 / _e324), (_e69 / _e324));
                        phi_9496_ = _e327;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e330 = phi_6824_;
                        let _e332 = phi_6826_;
                        let _e334 = phi_6828_;
                        local_3 = _e332;
                        local_4 = _e330;
                        local_6 = _e332;
                        if (_e334 < select(1u, 2u, _e321)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e338 = vec2<i32>(floor(_e319));
                            let _e340 = vec2<i32>(_e293.xy);
                            let _e341 = (vec2<i32>(1i, 1i) * _e340);
                            let _e344 = (((_e338 % _e341) + _e341) % _e341);
                            let _e346 = (_e341 - vec2<i32>(1i, 1i));
                            let _e351 = (_e340.x - 1i);
                            let _e354 = (_e338 + vec2<i32>(0i, 1i));
                            let _e357 = (((_e354 % _e341) + _e341) % _e341);
                            let _e364 = (_e338 + vec2<i32>(1i, 0i));
                            let _e367 = (((_e364 % _e341) + _e341) % _e341);
                            let _e374 = (_e338 + vec2<i32>(1i, 1i));
                            let _e377 = (((_e374 % _e341) + _e341) % _e341);
                            let _e386 = textureLoad(global_5, vec3<i32>(clamp(_e338.x, 0i, _e351), select((_e346 - _e344), _e344, (_e344 < _e340)).y, 0i).xy, 0i);
                            let _e389 = textureLoad(global_5, vec3<i32>(clamp(_e354.x, 0i, _e351), select((_e346 - _e357), _e357, (_e357 < _e340)).y, 0i).xy, 0i);
                            let _e392 = textureLoad(global_5, vec3<i32>(clamp(_e364.x, 0i, _e351), select((_e346 - _e367), _e367, (_e367 < _e340)).y, 0i).xy, 0i);
                            let _e395 = textureLoad(global_5, vec3<i32>(clamp(_e374.x, 0i, _e351), select((_e346 - _e377), _e377, (_e377 < _e340)).y, 0i).xy, 0i);
                            let _e397 = (_e319 - vec2<f32>(_e338));
                            let _e415 = mix((mix(_e386, _e392, vec4(_e397.x)) + ((_e389 - _e386) * _e397.y)), (mix(_e395, _e389, vec4((1f - _e397.x))) + ((_e392 - _e395) * (1f - _e397.y))), vec4(step(1f, (_e397.x + _e397.y))));
                            let _e416 = vec4((_e334 == 0u));
                            phi_6824_ = select(_e415, _e330, _e416);
                            phi_6826_ = select(_e332, _e415, _e416);
                            phi_6828_ = (_e334 + 1u);
                        }
                    }
                    if !(_e321) {
                        let _e604 = local_6;
                        phi_9480_ = _e604;
                    } else {
                        let _e424 = local_3;
                        let _e426 = local_4;
                        phi_9480_ = mix(_e424, _e426, vec4(fract(f32())));
                    }
                    let _e429 = phi_9480_;
                    phi_9495_ = _e429;
                    if ((_e297 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e429.x, _e429.y, _e429.z, select(0f, 1f, ((i32((round((_e429.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e446 = phi_9495_;
                    phi_9496_ = _e446;
                    break;
                }
            }
            let _e448 = phi_9496_;
            let _e452 = global.member[_e73].member_3;
            let _e457 = global.member[_e73].member_1[0i];
            let _e459 = _e261.xyz;
            let _e463 = fma((_e448.xyz - _e459), vec3(_e452.w), _e459);
            let _e467 = fma((_e448.w - _e261.w), _e452.w, _e261.w);
            let _e469 = fma(2.0078433f, step(_e467, -0.50392157f), _e467);
            let _e471 = fma(-2.0078433f, step(1.5039216f, _e469), _e469);
            let _e474 = fma(2.0078433f, step(_e463.x, -0.50392157f), _e463.x);
            let _e479 = fma(2.0078433f, step(_e463.y, -0.50392157f), _e463.y);
            let _e484 = fma(2.0078433f, step(_e463.z, -0.50392157f), _e463.z);
            let _e490 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e474), _e474), fma(-2.0078433f, step(1.5039216f, _e479), _e479), fma(-2.0078433f, step(1.5039216f, _e484), _e484), _e471).xyz, _e64.xyz, vec3<f32>(0f, 0f, 0f));
            let _e491 = fma(_e261.w, _e457, _e471);
            let _e494 = fma(2.0078433f, step(_e490.x, -0.50392157f), _e490.x);
            let _e500 = fma(2.0078433f, step(_e490.y, -0.50392157f), _e490.y);
            let _e506 = fma(2.0078433f, step(_e490.z, -0.50392157f), _e490.z);
            let _e511 = fma(2.0078433f, step(_e491, -0.50392157f), _e491);
            let _e515 = clamp(fma(-2.0078433f, step(1.5039216f, _e511), _e511), 0f, 1f);
            let _e519 = global.member[_e73].member_4;
            let _e530 = ((((_e519.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e494), _e494), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e500), _e500), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e506), _e506), 0f, 1f), _e511).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e534 = vec4<f32>(_e530.x, _e530.y, _e530.z, _e515);
            let _e544 = vec4<f32>(_e534.x, _e534.y, _e534.z, 0.03137255f);
            let _e548 = global_3.member[_e65].member_4;
            phi_11528_ = _e544;
            if (_e548 > 0u) {
                let _e569 = (f32(((_e548 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e544, vec4<f32>((f32(((_e548 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e548 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e548 >> u32(8u)) & 255u)) * 0.003921569f), _e569), vec4(_e569));
            }
            let _e574 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e515);
            phi_11530_ = _e574;
            phi_11531_ = true;
            break;
        }
    }
    let _e576 = phi_11529_;
    let _e578 = phi_11530_;
    let _e580 = phi_11531_;
    if !(_e580) {
        discard;
    }
    global_12 = _e578;
    global_13 = _e576;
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
