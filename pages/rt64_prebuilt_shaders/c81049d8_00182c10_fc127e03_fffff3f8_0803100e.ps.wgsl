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
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;
var<private> global_10: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3911_: u32;
    var phi_3912_: u32;
    var phi_3913_: f32;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4046_: i32;
    var phi_4115_: i32;
    var local: bool;
    var phi_4274_: i32;
    var local_1: bool;
    var phi_4343_: i32;
    var local_2: bool;
    var phi_4502_: i32;
    var local_3: bool;
    var phi_4571_: i32;
    var local_4: bool;
    var phi_4730_: i32;
    var local_5: bool;
    var phi_4799_: i32;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_8: vec4<f32>;
    var local_9: vec4<f32>;
    var local_10: vec4<f32>;

    let _e63 = global_5;
    let _e64 = global_6;
    let _e65 = global_7;
    let _e66 = global_8;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e64);
            let _e70 = dpdy(_e64);
            let _e74 = global_3.member[_e66].member;
            if (_e63.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = global_3.member[_e66].member_2;
            let _e83 = global_1.member[_e79].member_5;
            let _e87 = global_1.member[_e79].member_6;
            let _e91 = global_1.member[_e79].member_7;
            let _e95 = global_1.member[_e79].member_8;
            let _e99 = global_1.member[_e79].member_9;
            let _e103 = global_1.member[_e79].member_10;
            let _e107 = global_1.member[_e79].member_12;
            let _e108 = global_3.member[_e66].member_2;
            let _e112 = global_2.member[_e108].member;
            let _e116 = global_2.member[_e108].member_1;
            let _e120 = global_2.member[_e108].member_2;
            let _e124 = global_2.member[_e108].member_3;
            let _e128 = global_2.member[_e108].member_4;
            let _e132 = global_2.member[_e108].member_6;
            let _e137 = ((_e64 * 1f) * vec2<f32>(_e91, _e95));
            phi_3800_ = _e137;
            if !(((_e132 & 2u) != 0u)) {
                phi_3800_ = (round((_e137 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e143 = phi_3800_;
            phi_3806_ = _e143;
            if ((_e132 & 32u) != 0u) {
                phi_3806_ = (_e143 + vec2<f32>(0.5f, 0.5f));
            }
            let _e148 = phi_3806_;
            let _e154 = ((_e132 & 16u) != 0u);
            if _e154 {
                let _e155 = (_e69 * _e116);
                let _e156 = (_e70 * _e116);
                let _e161 = fma(0.5f, log2(max(dot(_e155, _e155), dot(_e156, _e156))), -0.25f);
                let _e163 = (_e128.z - 1f);
                let _e164 = floor(_e161);
                phi_3911_ = u32(min(_e164, _e163));
                phi_3912_ = u32(min((_e164 + 1f), _e163));
                phi_3913_ = _e161;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e171 = phi_3911_;
            let _e173 = phi_3912_;
            let _e175 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e178 = phi_3923_;
                let _e180 = phi_3925_;
                let _e182 = phi_3927_;
                local_6 = _e180;
                local_7 = _e178;
                local_10 = _e180;
                if (_e182 < select(1u, 2u, _e154)) {
                    let _e184 = (_e182 == 0u);
                    let _e185 = select(_e173, _e171, _e184);
                    let _e190 = vec2(f32((1u << u32((_e185 & 31u)))));
                    let _e191 = (fma(_e148, _e116, ((vec2<f32>(_e99, _e103) * _e112) * vec2<f32>(-0.25f, -0.25f))) / _e190);
                    let _e192 = (_e116 / _e190);
                    let _e194 = vec2<i32>(floor(_e191));
                    let _e206 = (fma(round((_e192.y * _e107)), 0.25f, (round((_e192.y * _e103)) * -0.25f)) + round((_e192.y - 1f)));
                    let _e208 = i32(clamp(f32(_e194.y), 0f, _e206));
                    let _e213 = i32(round((f32(_e83) * _e192.x)));
                    switch i32(0u) {
                        default: {
                            let _e216 = (_e213 != 0i);
                            local = _e216;
                            local_2 = _e216;
                            local_4 = _e216;
                            if _e216 {
                                phi_4046_ = (_e194.x - (_e213 * i32(floor((f32(_e194.x) / f32(_e213))))));
                                break;
                            } else {
                                phi_4046_ = _e194.x;
                                break;
                            }
                        }
                    }
                    let _e225 = phi_4046_;
                    let _e226 = vec2<i32>(_e225, _e208);
                    let _e230 = i32(round((f32(_e87) * _e192.y)));
                    switch i32(0u) {
                        default: {
                            let _e232 = (_e230 != 0i);
                            local_1 = _e232;
                            local_3 = _e232;
                            local_5 = _e232;
                            if _e232 {
                                phi_4115_ = (_e208 - (_e230 * i32(floor((f32(_e208) / f32(_e230))))));
                                break;
                            } else {
                                phi_4115_ = _e208;
                                break;
                            }
                        }
                    }
                    let _e241 = phi_4115_;
                    let _e248 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e226.x, _e241)) & _e124) + _e120));
                    let _e249 = (_e194 + vec2<i32>(0i, 1i));
                    let _e253 = i32(clamp(f32(_e249.y), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e257 = local;
                            if _e257 {
                                phi_4274_ = (_e249.x - (_e213 * i32(floor((f32(_e249.x) / f32(_e213))))));
                                break;
                            } else {
                                phi_4274_ = _e249.x;
                                break;
                            }
                        }
                    }
                    let _e266 = phi_4274_;
                    let _e267 = vec2<i32>(_e266, _e253);
                    switch i32(0u) {
                        default: {
                            let _e270 = local_1;
                            if _e270 {
                                phi_4343_ = (_e253 - (_e230 * i32(floor((f32(_e253) / f32(_e230))))));
                                break;
                            } else {
                                phi_4343_ = _e253;
                                break;
                            }
                        }
                    }
                    let _e279 = phi_4343_;
                    let _e286 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e267.x, _e279)) & _e124) + _e120));
                    let _e287 = (_e194 + vec2<i32>(1i, 0i));
                    let _e291 = i32(clamp(f32(_e287.y), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e295 = local_2;
                            if _e295 {
                                phi_4502_ = (_e287.x - (_e213 * i32(floor((f32(_e287.x) / f32(_e213))))));
                                break;
                            } else {
                                phi_4502_ = _e287.x;
                                break;
                            }
                        }
                    }
                    let _e304 = phi_4502_;
                    let _e305 = vec2<i32>(_e304, _e291);
                    switch i32(0u) {
                        default: {
                            let _e308 = local_3;
                            if _e308 {
                                phi_4571_ = (_e291 - (_e230 * i32(floor((f32(_e291) / f32(_e230))))));
                                break;
                            } else {
                                phi_4571_ = _e291;
                                break;
                            }
                        }
                    }
                    let _e317 = phi_4571_;
                    let _e324 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e305.x, _e317)) & _e124) + _e120));
                    let _e325 = (_e194 + vec2<i32>(1i, 1i));
                    let _e329 = i32(clamp(f32(_e325.y), 0f, _e206));
                    switch i32(0u) {
                        default: {
                            let _e333 = local_4;
                            if _e333 {
                                phi_4730_ = (_e325.x - (_e213 * i32(floor((f32(_e325.x) / f32(_e213))))));
                                break;
                            } else {
                                phi_4730_ = _e325.x;
                                break;
                            }
                        }
                    }
                    let _e342 = phi_4730_;
                    let _e343 = vec2<i32>(_e342, _e329);
                    switch i32(0u) {
                        default: {
                            let _e346 = local_5;
                            if _e346 {
                                phi_4799_ = (_e329 - (_e230 * i32(floor((f32(_e329) / f32(_e230))))));
                                break;
                            } else {
                                phi_4799_ = _e329;
                                break;
                            }
                        }
                    }
                    let _e355 = phi_4799_;
                    let _e362 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e343.x, _e355)) & _e124) + _e120));
                    let _e363 = bitcast<i32>(_e185);
                    let _e368 = textureLoad(global_4, vec3<i32>(_e248.x, _e248.y, _e363).xy, _e363);
                    let _e373 = textureLoad(global_4, vec3<i32>(_e286.x, _e286.y, _e363).xy, _e363);
                    let _e378 = textureLoad(global_4, vec3<i32>(_e324.x, _e324.y, _e363).xy, _e363);
                    let _e383 = textureLoad(global_4, vec3<i32>(_e362.x, _e362.y, _e363).xy, _e363);
                    let _e385 = (_e191 - vec2<f32>(_e194));
                    let _e403 = mix((mix(_e368, _e378, vec4(_e385.x)) + ((_e373 - _e368) * _e385.y)), (mix(_e383, _e373, vec4((1f - _e385.x))) + ((_e378 - _e383) * (1f - _e385.y))), vec4(step(1f, (_e385.x + _e385.y))));
                    let _e404 = vec4(_e184);
                    local_8 = select(_e403, _e178, _e404);
                    local_9 = select(_e180, _e403, _e404);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e565 = local_8;
                    phi_3923_ = _e565;
                    let _e568 = local_9;
                    phi_3925_ = _e568;
                    phi_3927_ = (_e182 + 1u);
                }
            }
            if !(_e154) {
                let _e588 = local_10;
                phi_6579_ = _e588;
            } else {
                let _e412 = local_6;
                let _e414 = local_7;
                phi_6579_ = mix(_e412, _e414, vec4(fract(_e175)));
            }
            let _e417 = phi_6579_;
            phi_6594_ = _e417;
            if ((_e132 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e417.x, _e417.y, _e417.z, select(0f, 1f, ((i32((round((_e417.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e434 = phi_6594_;
            let _e438 = global.member[_e74].member;
            let _e441 = fma(_e434.xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e443 = fma(0f, 0f, _e434.w);
            let _e445 = fma(2.0078433f, step(_e443, -0.50392157f), _e443);
            let _e447 = fma(-2.0078433f, step(1.5039216f, _e445), _e445);
            let _e450 = fma(2.0078433f, step(_e441.x, -0.50392157f), _e441.x);
            let _e455 = fma(2.0078433f, step(_e441.y, -0.50392157f), _e441.y);
            let _e460 = fma(2.0078433f, step(_e441.z, -0.50392157f), _e441.z);
            let _e466 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e450), _e450), fma(-2.0078433f, step(1.5039216f, _e455), _e455), fma(-2.0078433f, step(1.5039216f, _e460), _e460), _e447).xyz, _e438.xyz, vec3<f32>(0f, 0f, 0f));
            let _e467 = fma(0f, 0f, _e447);
            let _e470 = fma(2.0078433f, step(_e466.x, -0.50392157f), _e466.x);
            let _e476 = fma(2.0078433f, step(_e466.y, -0.50392157f), _e466.y);
            let _e482 = fma(2.0078433f, step(_e466.z, -0.50392157f), _e466.z);
            let _e487 = fma(2.0078433f, step(_e467, -0.50392157f), _e467);
            let _e491 = clamp(fma(-2.0078433f, step(1.5039216f, _e487), _e487), 0f, 1f);
            let _e495 = global.member[_e74].member_4;
            let _e506 = ((((_e495.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e470), _e470), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e476), _e476), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e482), _e482), 0f, 1f), _e487).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e510 = vec4<f32>(_e506.x, _e506.y, _e506.z, _e491);
            let _e520 = vec4<f32>(_e510.x, _e510.y, _e510.z, 0.03137255f);
            let _e524 = global_3.member[_e66].member_4;
            phi_11528_ = _e520;
            if (_e524 > 0u) {
                let _e545 = (f32(((_e524 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e520, vec4<f32>((f32(((_e524 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e524 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e524 >> u32(8u)) & 255u)) * 0.003921569f), _e545), vec4(_e545));
            }
            let _e550 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e491);
            phi_11530_ = _e550;
            phi_11531_ = true;
            break;
        }
    }
    let _e552 = phi_11529_;
    let _e554 = phi_11530_;
    let _e556 = phi_11531_;
    if !(_e556) {
        discard;
    }
    global_9 = _e554;
    global_10 = _e552;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e10 = global_9;
    let _e11 = global_10;
    return FragmentOutput(_e10, _e11);
}
