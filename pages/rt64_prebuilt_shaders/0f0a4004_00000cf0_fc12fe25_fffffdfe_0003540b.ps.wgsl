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

struct type_29 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_5: type_29;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3833_: vec2<f32>;
    var phi_3911_: u32;
    var phi_3912_: u32;
    var phi_3913_: f32;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4046_: i32;
    var phi_4115_: i32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e66 = global_6;
    let _e67 = global_7;
    let _e68 = global_9;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e67);
            let _e72 = dpdy(_e67);
            let _e76 = global_3.member[_e68].member;
            if (_e66.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e81 = global_5.member_1;
            let _e82 = _e81.yy;
            let _e84 = global_5.member_2;
            let _e85 = vec2<f32>(_e84, 0f);
            let _e86 = (floor(_e66.xy) + _e85);
            let _e90 = fma(-(floor((_e86 / _e82))), _e82, _e86);
            let _e95 = (select(_e90, (_e90 - _e82), (_e90 > (_e82 - vec2<f32>(0.015625f, 0.015625f)))) - _e85);
            let _e104 = vec2<f32>(_e71.x, _e72.y);
            let _e113 = global_3.member[_e68].member_5;
            let _e117 = global_3.member[_e68].member_6;
            let _e121 = global_3.member[_e68].member_7;
            let _e125 = global_3.member[_e68].member_8;
            let _e126 = vec2<f32>(_e121, _e125);
            phi_672_ = fma(-((vec2<f32>((_e95.x + _e84), _e95.y) % _e82)), _e104, _e67);
            if any((_e126 != vec2<f32>(0f, 0f))) {
                let _e129 = vec2<f32>(_e113, _e117);
                phi_672_ = fma(floor((((_e67 + ((_e71 + _e72) * 0.5f)) - _e129) / (_e126 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e126 == vec2<f32>(0f, 0f)))))), _e126, _e129);
            }
            let _e141 = phi_672_;
            let _e145 = global_3.member[_e68].member_2;
            let _e149 = global_1.member[_e145].member_5;
            let _e153 = global_1.member[_e145].member_6;
            let _e157 = global_1.member[_e145].member_7;
            let _e161 = global_1.member[_e145].member_8;
            let _e165 = global_1.member[_e145].member_9;
            let _e169 = global_1.member[_e145].member_10;
            let _e173 = global_1.member[_e145].member_11;
            let _e177 = global_1.member[_e145].member_12;
            let _e178 = global_3.member[_e68].member_2;
            let _e182 = global_2.member[_e178].member;
            let _e186 = global_2.member[_e178].member_1;
            let _e190 = global_2.member[_e178].member_2;
            let _e194 = global_2.member[_e178].member_3;
            let _e198 = global_2.member[_e178].member_4;
            let _e202 = global_2.member[_e178].member_6;
            let _e204 = ((_e202 & 2u) != 0u);
            let _e209 = ((select(_e141, fma(-(min(_e104, vec2<f32>(0f, 0f))), _e82, _e67), vec2(_e204)) * 1f) * vec2<f32>(_e157, _e161));
            phi_3800_ = _e209;
            if !(_e204) {
                phi_3800_ = (round((_e209 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e215 = phi_3800_;
            phi_3806_ = _e215;
            if ((_e202 & 32u) != 0u) {
                phi_3806_ = (_e215 + vec2<f32>(0.5f, 0.5f));
            }
            let _e220 = phi_3806_;
            let _e224 = fma(_e220, _e186, ((vec2<f32>(_e165, _e169) * _e182) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e224;
            if _e204 {
                phi_3833_ = (round((_e224 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e229 = phi_3833_;
            let _e231 = ((_e202 & 16u) != 0u);
            if _e231 {
                let _e232 = (_e71 * _e186);
                let _e233 = (_e72 * _e186);
                let _e238 = fma(0.5f, log2(max(dot(_e232, _e232), dot(_e233, _e233))), -0.25f);
                let _e240 = (_e198.z - 1f);
                let _e241 = floor(_e238);
                phi_3911_ = u32(min(_e241, _e240));
                phi_3912_ = u32(min((_e241 + 1f), _e240));
                phi_3913_ = _e238;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e248 = phi_3911_;
            let _e250 = phi_3912_;
            let _e252 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e255 = phi_3923_;
                let _e257 = phi_3925_;
                let _e259 = phi_3927_;
                local = _e257;
                local_1 = _e255;
                local_4 = _e257;
                if (_e259 < select(1u, 2u, _e231)) {
                    let _e261 = (_e259 == 0u);
                    let _e262 = select(_e250, _e248, _e261);
                    let _e267 = vec2(f32((1u << u32((_e262 & 31u)))));
                    let _e269 = (_e186 / _e267);
                    let _e271 = vec2<i32>(floor((_e229 / _e267)));
                    let _e285 = i32(clamp(f32(_e271.x), 0f, (fma(round((_e269.x * _e173)), 0.25f, (round((_e269.x * _e165)) * -0.25f)) + round((_e269.x - 1f)))));
                    let _e299 = i32(clamp(f32(_e271.y), 0f, (fma(round((_e269.y * _e177)), 0.25f, (round((_e269.y * _e169)) * -0.25f)) + round((_e269.y - 1f)))));
                    let _e303 = i32(round((f32(_e149) * _e269.x)));
                    switch i32(0u) {
                        default: {
                            if (_e303 != 0i) {
                                phi_4046_ = (_e285 - (_e303 * i32(floor((f32(_e285) / f32(_e303))))));
                                break;
                            } else {
                                phi_4046_ = _e285;
                                break;
                            }
                        }
                    }
                    let _e314 = phi_4046_;
                    let _e318 = i32(round((f32(_e153) * _e269.y)));
                    switch i32(0u) {
                        default: {
                            if (_e318 != 0i) {
                                phi_4115_ = (_e299 - (_e318 * i32(floor((f32(_e299) / f32(_e318))))));
                                break;
                            } else {
                                phi_4115_ = _e299;
                                break;
                            }
                        }
                    }
                    let _e329 = phi_4115_;
                    let _e334 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e314, _e329)) & _e194) + _e190));
                    let _e335 = bitcast<i32>(_e262);
                    let _e340 = textureLoad(global_4, vec3<i32>(_e334.x, _e334.y, _e335).xy, _e335);
                    let _e341 = vec4(_e261);
                    local_2 = select(_e340, _e255, _e341);
                    local_3 = select(_e257, _e340, _e341);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e433 = local_2;
                    phi_3923_ = _e433;
                    let _e436 = local_3;
                    phi_3925_ = _e436;
                    phi_3927_ = (_e259 + 1u);
                }
            }
            if !(_e231) {
                let _e444 = local_4;
                phi_6579_ = _e444;
            } else {
                let _e349 = local;
                let _e351 = local_1;
                phi_6579_ = mix(_e349, _e351, vec4(fract(_e252)));
            }
            let _e354 = phi_6579_;
            let _e358 = global.member[_e76].member_3;
            let _e361 = fma(_e354.xyz, _e358.xyz, vec3<f32>(0f, 0f, 0f));
            let _e364 = fma(2.0078433f, step(_e361.x, -0.50392157f), _e361.x);
            let _e370 = fma(2.0078433f, step(_e361.y, -0.50392157f), _e361.y);
            let _e376 = fma(2.0078433f, step(_e361.z, -0.50392157f), _e361.z);
            let _e380 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e364), _e364), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e370), _e370), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e376), _e376), 0f, 1f), 1f);
            let _e386 = vec4<f32>(_e380.x, _e380.y, _e380.z, min(0.03137255f, 0.02745098f));
            let _e390 = global_3.member[_e68].member_4;
            phi_11528_ = _e386;
            if (_e390 > 0u) {
                let _e411 = (f32(((_e390 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e386, vec4<f32>((f32(((_e390 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e390 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e390 >> u32(8u)) & 255u)) * 0.003921569f), _e411), vec4(_e411));
            }
            let _e416 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e416;
            phi_11531_ = true;
            break;
        }
    }
    let _e418 = phi_11529_;
    let _e420 = phi_11530_;
    let _e422 = phi_11531_;
    if !(_e422) {
        discard;
    }
    global_10 = _e420;
    global_11 = _e418;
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
