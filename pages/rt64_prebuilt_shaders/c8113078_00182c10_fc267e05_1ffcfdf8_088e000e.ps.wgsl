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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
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
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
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
                            let _e153 = (vec2<i32>(1i, 1i) * _e152);
                            let _e156 = (((_e150 % _e153) + _e153) % _e153);
                            let _e158 = (_e153 - vec2<i32>(1i, 1i));
                            let _e160 = select((_e158 - _e156), _e156, (_e156 < _e152));
                            let _e164 = ((((_e150 + vec2<i32>(0i, 1i)) % _e153) + _e153) % _e153);
                            let _e167 = select((_e158 - _e164), _e164, (_e164 < _e152));
                            let _e171 = ((((_e150 + vec2<i32>(1i, 0i)) % _e153) + _e153) % _e153);
                            let _e174 = select((_e158 - _e171), _e171, (_e171 < _e152));
                            let _e178 = ((((_e150 + vec2<i32>(1i, 1i)) % _e153) + _e153) % _e153);
                            let _e181 = select((_e158 - _e178), _e178, (_e178 < _e152));
                            let _e186 = textureLoad(global_4, vec3<i32>(_e160.x, _e160.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e167.x, _e167.y, 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(_e174.x, _e174.y, 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(_e181.x, _e181.y, 0i).xy, 0i);
                            let _e203 = (_e131 - vec2<f32>(_e150));
                            let _e221 = mix((mix(_e186, _e196, vec4(_e203.x)) + ((_e191 - _e186) * _e203.y)), (mix(_e201, _e191, vec4((1f - _e203.x))) + ((_e196 - _e201) * (1f - _e203.y))), vec4(step(1f, (_e203.x + _e203.y))));
                            let _e222 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e221, _e142, _e222);
                            phi_3925_ = select(_e144, _e221, _e222);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e534 = local_5;
                        phi_6579_ = _e534;
                    } else {
                        let _e230 = local;
                        let _e232 = local_1;
                        phi_6579_ = mix(_e230, _e232, vec4(fract(f32())));
                    }
                    let _e235 = phi_6579_;
                    phi_6595_ = _e235;
                    break;
                }
            }
            let _e237 = phi_6595_;
            let _e238 = global_3.member[_e64].member_2;
            let _e239 = (_e238 + 1u);
            let _e243 = global_1.member[_e239].member_7;
            let _e247 = global_1.member[_e239].member_8;
            let _e251 = global_1.member[_e239].member_9;
            let _e255 = global_1.member[_e239].member_10;
            let _e256 = global_3.member[_e64].member_2;
            let _e257 = (_e256 + 1u);
            let _e261 = global_2.member[_e257].member;
            let _e265 = global_2.member[_e257].member_1;
            let _e269 = global_2.member[_e257].member_4;
            let _e273 = global_2.member[_e257].member_6;
            switch i32(0u) {
                default: {
                    let _e279 = local_2;
                    let _e280 = (_e279 * vec2<f32>(_e243, _e247));
                    phi_6695_ = _e280;
                    if !(((_e273 & 2u) != 0u)) {
                        phi_6695_ = (round((_e280 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e286 = phi_6695_;
                    phi_6708_ = _e286;
                    if ((_e273 & 32u) != 0u) {
                        phi_6708_ = (_e286 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e291 = phi_6708_;
                    let _e295 = fma(_e291, _e265, ((vec2<f32>(_e251, _e255) * _e261) * vec2<f32>(-0.25f, -0.25f)));
                    let _e297 = ((_e273 & 16u) != 0u);
                    if _e297 {
                        let _e298 = _e269.xy;
                        let _e300 = (_e298 / _e265);
                        let _e303 = textureSampleGrad(global_5, global_7, (_e295 / _e298), (_e67 / _e300), (_e68 / _e300));
                        phi_9496_ = _e303;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e306 = phi_6824_;
                        let _e308 = phi_6826_;
                        let _e310 = phi_6828_;
                        local_3 = _e308;
                        local_4 = _e306;
                        local_6 = _e308;
                        if (_e310 < select(1u, 2u, _e297)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e314 = vec2<i32>(floor(_e295));
                            let _e316 = vec2<i32>(_e269.xy);
                            let _e317 = (vec2<i32>(1i, 1i) * _e316);
                            let _e320 = (((_e314 % _e317) + _e317) % _e317);
                            let _e322 = (_e317 - vec2<i32>(1i, 1i));
                            let _e324 = select((_e322 - _e320), _e320, (_e320 < _e316));
                            let _e328 = ((((_e314 + vec2<i32>(0i, 1i)) % _e317) + _e317) % _e317);
                            let _e331 = select((_e322 - _e328), _e328, (_e328 < _e316));
                            let _e335 = ((((_e314 + vec2<i32>(1i, 0i)) % _e317) + _e317) % _e317);
                            let _e338 = select((_e322 - _e335), _e335, (_e335 < _e316));
                            let _e342 = ((((_e314 + vec2<i32>(1i, 1i)) % _e317) + _e317) % _e317);
                            let _e345 = select((_e322 - _e342), _e342, (_e342 < _e316));
                            let _e350 = textureLoad(global_5, vec3<i32>(_e324.x, _e324.y, 0i).xy, 0i);
                            let _e355 = textureLoad(global_5, vec3<i32>(_e331.x, _e331.y, 0i).xy, 0i);
                            let _e360 = textureLoad(global_5, vec3<i32>(_e338.x, _e338.y, 0i).xy, 0i);
                            let _e365 = textureLoad(global_5, vec3<i32>(_e345.x, _e345.y, 0i).xy, 0i);
                            let _e367 = (_e295 - vec2<f32>(_e314));
                            let _e385 = mix((mix(_e350, _e360, vec4(_e367.x)) + ((_e355 - _e350) * _e367.y)), (mix(_e365, _e355, vec4((1f - _e367.x))) + ((_e360 - _e365) * (1f - _e367.y))), vec4(step(1f, (_e367.x + _e367.y))));
                            let _e386 = vec4((_e310 == 0u));
                            phi_6824_ = select(_e385, _e306, _e386);
                            phi_6826_ = select(_e308, _e385, _e386);
                            phi_6828_ = (_e310 + 1u);
                        }
                    }
                    if !(_e297) {
                        let _e546 = local_6;
                        phi_9480_ = _e546;
                    } else {
                        let _e394 = local_3;
                        let _e396 = local_4;
                        phi_9480_ = mix(_e394, _e396, vec4(fract(f32())));
                    }
                    let _e399 = phi_9480_;
                    phi_9496_ = _e399;
                    break;
                }
            }
            let _e401 = phi_9496_;
            let _e405 = global.member[_e72].member_3;
            let _e407 = _e237.xyz;
            let _e411 = fma((_e401.xyz - _e407), vec3(_e405.w), _e407);
            let _e412 = fma(0f, 0f, 1f);
            let _e414 = fma(2.0078433f, step(_e412, -0.50392157f), _e412);
            let _e416 = fma(-2.0078433f, step(1.5039216f, _e414), _e414);
            let _e419 = fma(2.0078433f, step(_e411.x, -0.50392157f), _e411.x);
            let _e424 = fma(2.0078433f, step(_e411.y, -0.50392157f), _e411.y);
            let _e429 = fma(2.0078433f, step(_e411.z, -0.50392157f), _e411.z);
            let _e435 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e419), _e419), fma(-2.0078433f, step(1.5039216f, _e424), _e424), fma(-2.0078433f, step(1.5039216f, _e429), _e429), _e416).xyz, _e405.xyz, vec3<f32>(0f, 0f, 0f));
            let _e436 = fma(0f, 0f, _e416);
            let _e439 = fma(2.0078433f, step(_e435.x, -0.50392157f), _e435.x);
            let _e445 = fma(2.0078433f, step(_e435.y, -0.50392157f), _e435.y);
            let _e451 = fma(2.0078433f, step(_e435.z, -0.50392157f), _e435.z);
            let _e456 = fma(2.0078433f, step(_e436, -0.50392157f), _e436);
            let _e461 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f));
            if (_e461 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e466 = global.member[_e72].member_4;
            let _e477 = ((((_e466.xyz * _e63.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e439), _e439), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e445), _e445), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e451), _e451), 0f, 1f), _e456).xyz * (1f - _e63.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e481 = vec4<f32>(_e477.x, _e477.y, _e477.z, 1f);
            let _e487 = vec4<f32>(_e481.x, _e481.y, _e481.z, min(_e461, 0.02745098f));
            let _e491 = global_3.member[_e64].member_4;
            phi_11528_ = _e487;
            if (_e491 > 0u) {
                let _e512 = (f32(((_e491 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e487, vec4<f32>((f32(((_e491 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e491 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e491 >> u32(8u)) & 255u)) * 0.003921569f), _e512), vec4(_e512));
            }
            let _e517 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e517;
            phi_11531_ = true;
            break;
        }
    }
    let _e519 = phi_11529_;
    let _e521 = phi_11530_;
    let _e523 = phi_11531_;
    if !(_e523) {
        discard;
    }
    global_12 = _e521;
    global_13 = _e519;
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
