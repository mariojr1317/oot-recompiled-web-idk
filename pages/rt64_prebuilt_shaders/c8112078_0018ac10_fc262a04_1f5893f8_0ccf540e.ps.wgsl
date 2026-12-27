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

    let _e64 = global_8;
    let _e65 = global_9;
    let _e66 = global_10;
    let _e67 = global_11;
    switch i32(0u) {
        default: {
            let _e70 = dpdx(_e65);
            let _e71 = dpdy(_e65);
            let _e75 = global_3.member[_e67].member;
            if (_e64.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e80 = global_3.member[_e67].member_2;
            let _e84 = global_1.member[_e80].member_7;
            let _e88 = global_1.member[_e80].member_8;
            let _e92 = global_1.member[_e80].member_9;
            let _e96 = global_1.member[_e80].member_10;
            let _e97 = global_3.member[_e67].member_2;
            let _e101 = global_2.member[_e97].member;
            let _e105 = global_2.member[_e97].member_1;
            let _e109 = global_2.member[_e97].member_4;
            let _e113 = global_2.member[_e97].member_6;
            switch i32(0u) {
                default: {
                    let _e117 = (_e65 * 1f);
                    let _e119 = (_e117 * vec2<f32>(_e84, _e88));
                    phi_3800_ = _e119;
                    local_2 = _e117;
                    if !(((_e113 & 2u) != 0u)) {
                        phi_3800_ = (round((_e119 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e125 = phi_3800_;
                    phi_3806_ = _e125;
                    if ((_e113 & 32u) != 0u) {
                        phi_3806_ = (_e125 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e130 = phi_3806_;
                    let _e134 = fma(_e130, _e105, ((vec2<f32>(_e92, _e96) * _e101) * vec2<f32>(-0.25f, -0.25f)));
                    let _e136 = ((_e113 & 16u) != 0u);
                    if _e136 {
                        let _e137 = _e109.xy;
                        let _e139 = (_e137 / _e105);
                        let _e142 = textureSampleGrad(global_4, global_6, (_e134 / _e137), (_e70 / _e139), (_e71 / _e139));
                        phi_6595_ = _e142;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e145 = phi_3923_;
                        let _e147 = phi_3925_;
                        let _e149 = phi_3927_;
                        local = _e147;
                        local_1 = _e145;
                        local_5 = _e147;
                        if (_e149 < select(1u, 2u, _e136)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e153 = vec2<i32>(floor(_e134));
                            let _e155 = vec2<i32>(_e109.xy);
                            let _e158 = (_e155.x - 1i);
                            let _e162 = (_e155.y - 1i);
                            let _e164 = (_e153 + vec2<i32>(0i, 1i));
                            let _e169 = (_e153 + vec2<i32>(1i, 0i));
                            let _e174 = (_e153 + vec2<i32>(1i, 1i));
                            let _e181 = textureLoad(global_4, vec3<i32>(clamp(_e153.x, 0i, _e158), clamp(_e153.y, 0i, _e162), 0i).xy, 0i);
                            let _e184 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e158), clamp(_e164.y, 0i, _e162), 0i).xy, 0i);
                            let _e187 = textureLoad(global_4, vec3<i32>(clamp(_e169.x, 0i, _e158), clamp(_e169.y, 0i, _e162), 0i).xy, 0i);
                            let _e190 = textureLoad(global_4, vec3<i32>(clamp(_e174.x, 0i, _e158), clamp(_e174.y, 0i, _e162), 0i).xy, 0i);
                            let _e192 = (_e134 - vec2<f32>(_e153));
                            let _e210 = mix((mix(_e181, _e187, vec4(_e192.x)) + ((_e184 - _e181) * _e192.y)), (mix(_e190, _e184, vec4((1f - _e192.x))) + ((_e187 - _e190) * (1f - _e192.y))), vec4(step(1f, (_e192.x + _e192.y))));
                            let _e211 = vec4((_e149 == 0u));
                            phi_3923_ = select(_e210, _e145, _e211);
                            phi_3925_ = select(_e147, _e210, _e211);
                            phi_3927_ = (_e149 + 1u);
                        }
                    }
                    if !(_e136) {
                        let _e538 = local_5;
                        phi_6579_ = _e538;
                    } else {
                        let _e219 = local;
                        let _e221 = local_1;
                        phi_6579_ = mix(_e219, _e221, vec4(fract(f32())));
                    }
                    let _e224 = phi_6579_;
                    phi_6594_ = _e224;
                    if ((_e113 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e224.x, _e224.y, _e224.z, select(0f, 1f, ((i32((round((_e224.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e241 = phi_6594_;
                    phi_6595_ = _e241;
                    break;
                }
            }
            let _e243 = phi_6595_;
            let _e244 = global_3.member[_e67].member_2;
            let _e245 = (_e244 + 1u);
            let _e249 = global_1.member[_e245].member_7;
            let _e253 = global_1.member[_e245].member_8;
            let _e257 = global_1.member[_e245].member_9;
            let _e261 = global_1.member[_e245].member_10;
            let _e262 = global_3.member[_e67].member_2;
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
                        let _e309 = textureSampleGrad(global_5, global_7, (_e301 / _e304), (_e70 / _e306), (_e71 / _e306));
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
                            let _e325 = (_e322.x - 1i);
                            let _e329 = (_e322.y - 1i);
                            let _e331 = (_e320 + vec2<i32>(0i, 1i));
                            let _e336 = (_e320 + vec2<i32>(1i, 0i));
                            let _e341 = (_e320 + vec2<i32>(1i, 1i));
                            let _e348 = textureLoad(global_5, vec3<i32>(clamp(_e320.x, 0i, _e325), clamp(_e320.y, 0i, _e329), 0i).xy, 0i);
                            let _e351 = textureLoad(global_5, vec3<i32>(clamp(_e331.x, 0i, _e325), clamp(_e331.y, 0i, _e329), 0i).xy, 0i);
                            let _e354 = textureLoad(global_5, vec3<i32>(clamp(_e336.x, 0i, _e325), clamp(_e336.y, 0i, _e329), 0i).xy, 0i);
                            let _e357 = textureLoad(global_5, vec3<i32>(clamp(_e341.x, 0i, _e325), clamp(_e341.y, 0i, _e329), 0i).xy, 0i);
                            let _e359 = (_e301 - vec2<f32>(_e320));
                            let _e377 = mix((mix(_e348, _e354, vec4(_e359.x)) + ((_e351 - _e348) * _e359.y)), (mix(_e357, _e351, vec4((1f - _e359.x))) + ((_e354 - _e357) * (1f - _e359.y))), vec4(step(1f, (_e359.x + _e359.y))));
                            let _e378 = vec4((_e316 == 0u));
                            phi_6824_ = select(_e377, _e312, _e378);
                            phi_6826_ = select(_e314, _e377, _e378);
                            phi_6828_ = (_e316 + 1u);
                        }
                    }
                    if !(_e303) {
                        let _e551 = local_6;
                        phi_9480_ = _e551;
                    } else {
                        let _e386 = local_3;
                        let _e388 = local_4;
                        phi_9480_ = mix(_e386, _e388, vec4(fract(f32())));
                    }
                    let _e391 = phi_9480_;
                    phi_9495_ = _e391;
                    if ((_e279 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e391.x, _e391.y, _e391.z, select(0f, 1f, ((i32((round((_e391.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e408 = phi_9495_;
                    phi_9496_ = _e408;
                    break;
                }
            }
            let _e410 = phi_9496_;
            let _e414 = global.member[_e75].member_3;
            let _e416 = _e243.xyz;
            let _e420 = fma((_e410.xyz - _e416), vec3(_e414.w), _e416);
            let _e424 = fma((_e410.w - _e243.w), _e414.w, _e243.w);
            let _e426 = fma(2.0078433f, step(_e424, -0.50392157f), _e424);
            let _e431 = fma(2.0078433f, step(_e420.x, -0.50392157f), _e420.x);
            let _e436 = fma(2.0078433f, step(_e420.y, -0.50392157f), _e420.y);
            let _e441 = fma(2.0078433f, step(_e420.z, -0.50392157f), _e420.z);
            let _e447 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e431), _e431), fma(-2.0078433f, step(1.5039216f, _e436), _e436), fma(-2.0078433f, step(1.5039216f, _e441), _e441), fma(-2.0078433f, step(1.5039216f, _e426), _e426)).xyz, _e66.xyz, vec3<f32>(0f, 0f, 0f));
            let _e450 = fma(2.0078433f, step(_e447.x, -0.50392157f), _e447.x);
            let _e456 = fma(2.0078433f, step(_e447.y, -0.50392157f), _e447.y);
            let _e462 = fma(2.0078433f, step(_e447.z, -0.50392157f), _e447.z);
            let _e470 = global.member[_e75].member_4;
            let _e481 = ((((_e470.xyz * _e66.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e450), _e450), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e462), _e462), 0f, 1f), f32()).xyz * (1f - _e66.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e485 = vec4<f32>(_e481.x, _e481.y, _e481.z, 1f);
            let _e491 = vec4<f32>(_e485.x, _e485.y, _e485.z, min(0.03137255f, 0.02745098f));
            let _e495 = global_3.member[_e67].member_4;
            phi_11528_ = _e491;
            if (_e495 > 0u) {
                let _e516 = (f32(((_e495 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e491, vec4<f32>((f32(((_e495 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e495 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e495 >> u32(8u)) & 255u)) * 0.003921569f), _e516), vec4(_e516));
            }
            let _e521 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e521;
            phi_11531_ = true;
            break;
        }
    }
    let _e523 = phi_11529_;
    let _e525 = phi_11530_;
    let _e527 = phi_11531_;
    if !(_e527) {
        discard;
    }
    global_12 = _e525;
    global_13 = _e523;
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
