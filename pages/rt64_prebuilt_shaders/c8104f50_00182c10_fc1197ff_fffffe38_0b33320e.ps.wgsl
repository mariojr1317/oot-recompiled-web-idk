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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_32 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: vec2<f32>,
    member_5: vec2<f32>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
    @builtin(frag_depth) member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<immediate> global_7: type_32;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: f32 = 0f;

fn function_() {
    var local: array<f32, 4>;
    var phi_586_: bool;
    var phi_593_: f32;
    var phi_595_: f32;
    var phi_598_: u32;
    var phi_616_: f32;
    var phi_621_: bool;
    var phi_630_: bool;
    var phi_636_: f32;
    var phi_596_: f32;
    var phi_3844_: vec2<f32>;
    var phi_3850_: vec2<f32>;
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6638_: vec4<f32>;
    var phi_6639_: vec4<f32>;
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: f32;

    let _e71 = global_8;
    let _e72 = global_9;
    let _e73 = global_10;
    let _e74 = global_11;
    switch i32(0u) {
        default: {
            let _e77 = dpdx(_e71.z);
            let _e78 = dpdy(_e71.z);
            let _e79 = dpdx(_e72);
            let _e80 = dpdy(_e72);
            let _e84 = global_3.member[_e74].member;
            if (_e71.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e91 = global_6.member_1[1i];
            let _e93 = max(_e71.z, 0f);
            let _e95 = global_7.member_1;
            let _e96 = (_e95 != 0u);
            let _e100 = global.member[_e84].member_7;
            phi_586_ = false;
            if (_e100 != 0i) {
                phi_586_ = !(_e96);
            }
            let _e104 = phi_586_;
            let _e105 = select(((abs(_e77) + abs(_e78)) * _e91), 0f, _e104);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e96 {
                phi_593_ = (_e93 + _e105);
            } else {
                phi_593_ = (_e93 - _e105);
            }
            let _e109 = phi_593_;
            phi_595_ = _e109;
            phi_598_ = 0u;
            loop {
                let _e111 = phi_595_;
                let _e113 = phi_598_;
                local_5 = _e111;
                if (_e113 < 4u) {
                    let _e119 = (0.0005f / f32((1u << u32((_e113 & 31u)))));
                    let _e121 = local[_e113];
                    if (_e113 < 3u) {
                        let _e125 = local[(_e113 + 1u)];
                        phi_616_ = _e125;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e127 = phi_616_;
                    phi_621_ = false;
                    if _e96 {
                        phi_621_ = ((_e93 + _e119) >= _e121);
                    }
                    let _e131 = phi_621_;
                    if _e131 {
                        phi_596_ = max(_e111, min((_e93 + _e119), bitcast<f32>((bitcast<u32>(_e127) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e96) {
                            phi_630_ = ((_e93 - _e119) < _e127);
                        }
                        let _e136 = phi_630_;
                        phi_636_ = _e111;
                        if _e136 {
                            phi_636_ = min(_e111, max((_e93 - _e119), _e121));
                        }
                        let _e141 = phi_636_;
                        phi_596_ = _e141;
                    }
                    let _e149 = phi_596_;
                    local_3 = _e149;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e467 = local_3;
                    phi_595_ = _e467;
                    phi_598_ = (_e113 + 1u);
                }
            }
            let _e154 = global_3.member[_e74].member_2;
            let _e158 = global_1.member[_e154].member_7;
            let _e162 = global_1.member[_e154].member_8;
            let _e166 = global_1.member[_e154].member_9;
            let _e170 = global_1.member[_e154].member_10;
            let _e171 = global_3.member[_e74].member_2;
            let _e175 = global_2.member[_e171].member;
            let _e179 = global_2.member[_e171].member_1;
            let _e183 = global_2.member[_e171].member_4;
            let _e187 = global_2.member[_e171].member_6;
            switch i32(0u) {
                default: {
                    let _e193 = ((_e72 * 1f) * vec2<f32>(_e158, _e162));
                    phi_3844_ = _e193;
                    if !(((_e187 & 2u) != 0u)) {
                        phi_3844_ = (round((_e193 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e199 = phi_3844_;
                    phi_3850_ = _e199;
                    if ((_e187 & 32u) != 0u) {
                        phi_3850_ = (_e199 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e204 = phi_3850_;
                    let _e208 = fma(_e204, _e179, ((vec2<f32>(_e166, _e170) * _e175) * vec2<f32>(-0.25f, -0.25f)));
                    let _e210 = ((_e187 & 16u) != 0u);
                    if _e210 {
                        let _e211 = _e183.xy;
                        let _e213 = (_e211 / _e179);
                        let _e216 = textureSampleGrad(global_4, global_5, (_e208 / _e211), (_e79 / _e213), (_e80 / _e213));
                        phi_6639_ = _e216;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e219 = phi_3967_;
                        let _e221 = phi_3969_;
                        let _e223 = phi_3971_;
                        local_1 = _e221;
                        local_2 = _e219;
                        local_4 = _e221;
                        if (_e223 < select(1u, 2u, _e210)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e227 = vec2<i32>(floor(_e208));
                            let _e229 = vec2<i32>(_e183.xy);
                            let _e230 = (vec2<i32>(2i, 1i) * _e229);
                            let _e233 = (((_e227 % _e230) + _e230) % _e230);
                            let _e235 = (_e230 - vec2<i32>(1i, 1i));
                            let _e241 = (_e229.y - 1i);
                            let _e243 = (_e227 + vec2<i32>(0i, 1i));
                            let _e246 = (((_e243 % _e230) + _e230) % _e230);
                            let _e253 = (_e227 + vec2<i32>(1i, 0i));
                            let _e256 = (((_e253 % _e230) + _e230) % _e230);
                            let _e263 = (_e227 + vec2<i32>(1i, 1i));
                            let _e266 = (((_e263 % _e230) + _e230) % _e230);
                            let _e275 = textureLoad(global_4, vec3<i32>(select((_e235 - _e233), _e233, (_e233 < _e229)).x, clamp(_e227.y, 0i, _e241), 0i).xy, 0i);
                            let _e278 = textureLoad(global_4, vec3<i32>(select((_e235 - _e246), _e246, (_e246 < _e229)).x, clamp(_e243.y, 0i, _e241), 0i).xy, 0i);
                            let _e281 = textureLoad(global_4, vec3<i32>(select((_e235 - _e256), _e256, (_e256 < _e229)).x, clamp(_e253.y, 0i, _e241), 0i).xy, 0i);
                            let _e284 = textureLoad(global_4, vec3<i32>(select((_e235 - _e266), _e266, (_e266 < _e229)).x, clamp(_e263.y, 0i, _e241), 0i).xy, 0i);
                            let _e286 = (_e208 - vec2<f32>(_e227));
                            let _e304 = mix((mix(_e275, _e281, vec4(_e286.x)) + ((_e278 - _e275) * _e286.y)), (mix(_e284, _e278, vec4((1f - _e286.x))) + ((_e281 - _e284) * (1f - _e286.y))), vec4(step(1f, (_e286.x + _e286.y))));
                            let _e305 = vec4((_e223 == 0u));
                            phi_3967_ = select(_e304, _e219, _e305);
                            phi_3969_ = select(_e221, _e304, _e305);
                            phi_3971_ = (_e223 + 1u);
                        }
                    }
                    if !(_e210) {
                        let _e483 = local_4;
                        phi_6623_ = _e483;
                    } else {
                        let _e313 = local_1;
                        let _e315 = local_2;
                        phi_6623_ = mix(_e313, _e315, vec4(fract(f32())));
                    }
                    let _e318 = phi_6623_;
                    phi_6638_ = _e318;
                    if ((_e187 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e318.x, _e318.y, _e318.z, select(0f, 1f, ((i32((round((_e318.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e335 = phi_6638_;
                    phi_6639_ = _e335;
                    break;
                }
            }
            let _e337 = phi_6639_;
            let _e341 = global.member[_e84].member;
            let _e344 = fma(_e337.xyz, _e341.xyz, vec3<f32>(0f, 0f, 0f));
            let _e347 = fma(_e337.w, _e341.w, 0f);
            let _e349 = fma(2.0078433f, step(_e347, -0.50392157f), _e347);
            let _e351 = fma(-2.0078433f, step(1.5039216f, _e349), _e349);
            let _e354 = fma(2.0078433f, step(_e344.x, -0.50392157f), _e344.x);
            let _e359 = fma(2.0078433f, step(_e344.y, -0.50392157f), _e344.y);
            let _e364 = fma(2.0078433f, step(_e344.z, -0.50392157f), _e344.z);
            let _e369 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e354), _e354), fma(-2.0078433f, step(1.5039216f, _e359), _e359), fma(-2.0078433f, step(1.5039216f, _e364), _e364), _e351).xyz);
            let _e370 = fma(0f, 0f, _e351);
            let _e373 = fma(2.0078433f, step(_e369.x, -0.50392157f), _e369.x);
            let _e379 = fma(2.0078433f, step(_e369.y, -0.50392157f), _e369.y);
            let _e385 = fma(2.0078433f, step(_e369.z, -0.50392157f), _e369.z);
            let _e390 = fma(2.0078433f, step(_e370, -0.50392157f), _e370);
            let _e394 = clamp(fma(-2.0078433f, step(1.5039216f, _e390), _e390), 0f, 1f);
            let _e398 = global.member[_e84].member_4;
            let _e409 = ((((_e398.xyz * _e73.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e373), _e373), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e379), _e379), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e385), _e385), 0f, 1f), _e390).xyz * (1f - _e73.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e413 = vec4<f32>(_e409.x, _e409.y, _e409.z, _e394);
            let _e423 = vec4<f32>(_e413.x, _e413.y, _e413.z, 0f);
            let _e427 = global_3.member[_e74].member_4;
            phi_11572_ = _e423;
            if (_e427 > 0u) {
                let _e448 = (f32(((_e427 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e423, vec4<f32>((f32(((_e427 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e427 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e427 >> u32(8u)) & 255u)) * 0.003921569f), _e448), vec4(_e448));
            }
            let _e453 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e394);
            phi_11574_ = _e453;
            let _e491 = local_5;
            phi_11575_ = _e491;
            phi_11576_ = true;
            break;
        }
    }
    let _e455 = phi_11573_;
    let _e457 = phi_11574_;
    let _e459 = phi_11575_;
    let _e461 = phi_11576_;
    if !(_e461) {
        discard;
    }
    global_12 = _e457;
    global_13 = _e455;
    global_14 = _e459;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e11 = global_12;
    let _e12 = global_13;
    let _e13 = global_14;
    return FragmentOutput(_e11, _e12, _e13);
}
