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
@group(1) @binding(8)
var global_5: sampler;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e61 = global_6;
    let _e62 = global_7;
    let _e63 = global_9;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_9;
            let _e80 = global_3.member[_e63].member_10;
            let _e84 = global_3.member[_e63].member_11;
            let _e88 = global_3.member[_e63].member_12;
            phi_692_ = _e62;
            if (_e84 >= _e76) {
                phi_692_ = clamp(_e62, vec2<f32>(_e76, _e80), vec2<f32>(_e84, _e88));
            }
            let _e94 = phi_692_;
            let _e98 = global_3.member[_e63].member_2;
            let _e102 = global_1.member[_e98].member_7;
            let _e106 = global_1.member[_e98].member_8;
            let _e110 = global_1.member[_e98].member_9;
            let _e114 = global_1.member[_e98].member_10;
            let _e115 = global_3.member[_e63].member_2;
            let _e119 = global_2.member[_e115].member;
            let _e123 = global_2.member[_e115].member_1;
            let _e127 = global_2.member[_e115].member_4;
            let _e131 = global_2.member[_e115].member_6;
            switch i32(0u) {
                default: {
                    let _e137 = ((_e94 * 1f) * vec2<f32>(_e102, _e106));
                    phi_3800_ = _e137;
                    if !(((_e131 & 2u) != 0u)) {
                        phi_3800_ = (round((_e137 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e143 = phi_3800_;
                    phi_3806_ = _e143;
                    if ((_e131 & 32u) != 0u) {
                        phi_3806_ = (_e143 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e148 = phi_3806_;
                    let _e152 = fma(_e148, _e123, ((vec2<f32>(_e110, _e114) * _e119) * vec2<f32>(-0.25f, -0.25f)));
                    let _e154 = ((_e131 & 16u) != 0u);
                    if _e154 {
                        let _e155 = _e127.xy;
                        let _e157 = (_e155 / _e123);
                        let _e160 = textureSampleGrad(global_4, global_5, (_e152 / _e155), (_e66 / _e157), (_e67 / _e157));
                        phi_6595_ = _e160;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e163 = phi_3923_;
                        let _e165 = phi_3925_;
                        let _e167 = phi_3927_;
                        local = _e165;
                        local_1 = _e163;
                        local_2 = _e165;
                        if (_e167 < select(1u, 2u, _e154)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e171 = vec2<i32>(floor(_e152));
                            let _e173 = vec2<i32>(_e127.xy);
                            let _e174 = (vec2<i32>(2i, 1i) * _e173);
                            let _e177 = (((_e171 % _e174) + _e174) % _e174);
                            let _e179 = (_e174 - vec2<i32>(1i, 1i));
                            let _e185 = (_e173.y - 1i);
                            let _e187 = (_e171 + vec2<i32>(0i, 1i));
                            let _e190 = (((_e187 % _e174) + _e174) % _e174);
                            let _e197 = (_e171 + vec2<i32>(1i, 0i));
                            let _e200 = (((_e197 % _e174) + _e174) % _e174);
                            let _e207 = (_e171 + vec2<i32>(1i, 1i));
                            let _e210 = (((_e207 % _e174) + _e174) % _e174);
                            let _e219 = textureLoad(global_4, vec3<i32>(select((_e179 - _e177), _e177, (_e177 < _e173)).x, clamp(_e171.y, 0i, _e185), 0i).xy, 0i);
                            let _e222 = textureLoad(global_4, vec3<i32>(select((_e179 - _e190), _e190, (_e190 < _e173)).x, clamp(_e187.y, 0i, _e185), 0i).xy, 0i);
                            let _e225 = textureLoad(global_4, vec3<i32>(select((_e179 - _e200), _e200, (_e200 < _e173)).x, clamp(_e197.y, 0i, _e185), 0i).xy, 0i);
                            let _e228 = textureLoad(global_4, vec3<i32>(select((_e179 - _e210), _e210, (_e210 < _e173)).x, clamp(_e207.y, 0i, _e185), 0i).xy, 0i);
                            let _e230 = (_e152 - vec2<f32>(_e171));
                            let _e248 = mix((mix(_e219, _e225, vec4(_e230.x)) + ((_e222 - _e219) * _e230.y)), (mix(_e228, _e222, vec4((1f - _e230.x))) + ((_e225 - _e228) * (1f - _e230.y))), vec4(step(1f, (_e230.x + _e230.y))));
                            let _e249 = vec4((_e167 == 0u));
                            phi_3923_ = select(_e248, _e163, _e249);
                            phi_3925_ = select(_e165, _e248, _e249);
                            phi_3927_ = (_e167 + 1u);
                        }
                    }
                    if !(_e154) {
                        let _e379 = local_2;
                        phi_6579_ = _e379;
                    } else {
                        let _e257 = local;
                        let _e259 = local_1;
                        phi_6579_ = mix(_e257, _e259, vec4(fract(f32())));
                    }
                    let _e262 = phi_6579_;
                    phi_6594_ = _e262;
                    if ((_e131 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e262.x, _e262.y, _e262.z, select(0f, 1f, ((i32((round((_e262.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e279 = phi_6594_;
                    phi_6595_ = _e279;
                    break;
                }
            }
            let _e281 = phi_6595_;
            let _e285 = global.member[_e71].member;
            let _e288 = fma(_e281.xyz, _e285.xyz, vec3<f32>(0f, 0f, 0f));
            let _e291 = fma(_e281.w, _e285.w, 0f);
            let _e294 = fma(2.0078433f, step(_e288.x, -0.50392157f), _e288.x);
            let _e300 = fma(2.0078433f, step(_e288.y, -0.50392157f), _e288.y);
            let _e306 = fma(2.0078433f, step(_e288.z, -0.50392157f), _e288.z);
            let _e311 = fma(2.0078433f, step(_e291, -0.50392157f), _e291);
            let _e314 = clamp(fma(-2.0078433f, step(1.5039216f, _e311), _e311), 0f, 1f);
            let _e319 = global.member[_e71].member_5[3i];
            if (_e314 < _e319) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e321 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e294), _e294), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e300), _e300), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e306), _e306), 0f, 1f), _e314);
            let _e331 = vec4<f32>(_e321.x, _e321.y, _e321.z, 0.02745098f);
            let _e335 = global_3.member[_e63].member_4;
            phi_11528_ = _e331;
            if (_e335 > 0u) {
                let _e356 = (f32(((_e335 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e331, vec4<f32>((f32(((_e335 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e335 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e335 >> u32(8u)) & 255u)) * 0.003921569f), _e356), vec4(_e356));
            }
            let _e361 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e314);
            phi_11530_ = _e361;
            phi_11531_ = true;
            break;
        }
    }
    let _e363 = phi_11529_;
    let _e365 = phi_11530_;
    let _e367 = phi_11531_;
    if !(_e367) {
        discard;
    }
    global_10 = _e365;
    global_11 = _e363;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e10 = global_10;
    let _e11 = global_11;
    return FragmentOutput(_e10, _e11);
}
