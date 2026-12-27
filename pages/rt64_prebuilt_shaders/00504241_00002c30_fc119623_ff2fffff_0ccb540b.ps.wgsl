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

    let _e60 = global_6;
    let _e61 = global_7;
    let _e62 = global_9;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_9;
            let _e79 = global_3.member[_e62].member_10;
            let _e83 = global_3.member[_e62].member_11;
            let _e87 = global_3.member[_e62].member_12;
            phi_692_ = _e61;
            if (_e83 >= _e75) {
                phi_692_ = clamp(_e61, vec2<f32>(_e75, _e79), vec2<f32>(_e83, _e87));
            }
            let _e93 = phi_692_;
            let _e97 = global_3.member[_e62].member_2;
            let _e101 = global_1.member[_e97].member_7;
            let _e105 = global_1.member[_e97].member_8;
            let _e109 = global_1.member[_e97].member_9;
            let _e113 = global_1.member[_e97].member_10;
            let _e114 = global_3.member[_e62].member_2;
            let _e118 = global_2.member[_e114].member;
            let _e122 = global_2.member[_e114].member_1;
            let _e126 = global_2.member[_e114].member_4;
            let _e130 = global_2.member[_e114].member_6;
            switch i32(0u) {
                default: {
                    let _e136 = ((_e93 * 1f) * vec2<f32>(_e101, _e105));
                    phi_3800_ = _e136;
                    if !(((_e130 & 2u) != 0u)) {
                        phi_3800_ = (round((_e136 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e142 = phi_3800_;
                    phi_3806_ = _e142;
                    if ((_e130 & 32u) != 0u) {
                        phi_3806_ = (_e142 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e147 = phi_3806_;
                    let _e151 = fma(_e147, _e122, ((vec2<f32>(_e109, _e113) * _e118) * vec2<f32>(-0.25f, -0.25f)));
                    let _e153 = ((_e130 & 16u) != 0u);
                    if _e153 {
                        let _e154 = _e126.xy;
                        let _e156 = (_e154 / _e122);
                        let _e159 = textureSampleGrad(global_4, global_5, (_e151 / _e154), (_e65 / _e156), (_e66 / _e156));
                        phi_6595_ = _e159;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e162 = phi_3923_;
                        let _e164 = phi_3925_;
                        let _e166 = phi_3927_;
                        local = _e164;
                        local_1 = _e162;
                        local_2 = _e164;
                        if (_e166 < select(1u, 2u, _e153)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e170 = vec2<i32>(floor(_e151));
                            let _e172 = vec2<i32>(_e126.xy);
                            let _e175 = (_e172.x - 1i);
                            let _e179 = (_e172.y - 1i);
                            let _e181 = (_e170 + vec2<i32>(0i, 1i));
                            let _e186 = (_e170 + vec2<i32>(1i, 0i));
                            let _e191 = (_e170 + vec2<i32>(1i, 1i));
                            let _e198 = textureLoad(global_4, vec3<i32>(clamp(_e170.x, 0i, _e175), clamp(_e170.y, 0i, _e179), 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(clamp(_e181.x, 0i, _e175), clamp(_e181.y, 0i, _e179), 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(clamp(_e186.x, 0i, _e175), clamp(_e186.y, 0i, _e179), 0i).xy, 0i);
                            let _e207 = textureLoad(global_4, vec3<i32>(clamp(_e191.x, 0i, _e175), clamp(_e191.y, 0i, _e179), 0i).xy, 0i);
                            let _e209 = (_e151 - vec2<f32>(_e170));
                            let _e227 = mix((mix(_e198, _e204, vec4(_e209.x)) + ((_e201 - _e198) * _e209.y)), (mix(_e207, _e201, vec4((1f - _e209.x))) + ((_e204 - _e207) * (1f - _e209.y))), vec4(step(1f, (_e209.x + _e209.y))));
                            let _e228 = vec4((_e166 == 0u));
                            phi_3923_ = select(_e227, _e162, _e228);
                            phi_3925_ = select(_e164, _e227, _e228);
                            phi_3927_ = (_e166 + 1u);
                        }
                    }
                    if !(_e153) {
                        let _e358 = local_2;
                        phi_6579_ = _e358;
                    } else {
                        let _e236 = local;
                        let _e238 = local_1;
                        phi_6579_ = mix(_e236, _e238, vec4(fract(f32())));
                    }
                    let _e241 = phi_6579_;
                    phi_6594_ = _e241;
                    if ((_e130 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e241.x, _e241.y, _e241.z, select(0f, 1f, ((i32((round((_e241.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e258 = phi_6594_;
                    phi_6595_ = _e258;
                    break;
                }
            }
            let _e260 = phi_6595_;
            let _e264 = global.member[_e70].member;
            let _e267 = fma(_e260.xyz, _e264.xyz, vec3<f32>(0f, 0f, 0f));
            let _e270 = fma(_e260.w, _e264.w, 0f);
            let _e273 = fma(2.0078433f, step(_e267.x, -0.50392157f), _e267.x);
            let _e279 = fma(2.0078433f, step(_e267.y, -0.50392157f), _e267.y);
            let _e285 = fma(2.0078433f, step(_e267.z, -0.50392157f), _e267.z);
            let _e290 = fma(2.0078433f, step(_e270, -0.50392157f), _e270);
            let _e293 = clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f);
            let _e298 = global.member[_e70].member_5[3i];
            if (_e293 < _e298) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e300 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e285), _e285), 0f, 1f), _e293);
            let _e310 = vec4<f32>(_e300.x, _e300.y, _e300.z, 0.02745098f);
            let _e314 = global_3.member[_e62].member_4;
            phi_11528_ = _e310;
            if (_e314 > 0u) {
                let _e335 = (f32(((_e314 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e310, vec4<f32>((f32(((_e314 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e314 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e314 >> u32(8u)) & 255u)) * 0.003921569f), _e335), vec4(_e335));
            }
            let _e340 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e293);
            phi_11530_ = _e340;
            phi_11531_ = true;
            break;
        }
    }
    let _e342 = phi_11529_;
    let _e344 = phi_11530_;
    let _e346 = phi_11531_;
    if !(_e346) {
        discard;
    }
    global_10 = _e344;
    global_11 = _e342;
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
