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

    let _e58 = global_6;
    let _e59 = global_7;
    let _e60 = global_9;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e59);
            let _e64 = dpdy(_e59);
            let _e68 = global_3.member[_e60].member;
            if (_e58.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e73 = global_3.member[_e60].member_9;
            let _e77 = global_3.member[_e60].member_10;
            let _e81 = global_3.member[_e60].member_11;
            let _e85 = global_3.member[_e60].member_12;
            phi_692_ = _e59;
            if (_e81 >= _e73) {
                phi_692_ = clamp(_e59, vec2<f32>(_e73, _e77), vec2<f32>(_e81, _e85));
            }
            let _e91 = phi_692_;
            let _e95 = global_3.member[_e60].member_2;
            let _e99 = global_1.member[_e95].member_7;
            let _e103 = global_1.member[_e95].member_8;
            let _e107 = global_1.member[_e95].member_9;
            let _e111 = global_1.member[_e95].member_10;
            let _e112 = global_3.member[_e60].member_2;
            let _e116 = global_2.member[_e112].member;
            let _e120 = global_2.member[_e112].member_1;
            let _e124 = global_2.member[_e112].member_4;
            let _e128 = global_2.member[_e112].member_6;
            switch i32(0u) {
                default: {
                    let _e134 = ((_e91 * 1f) * vec2<f32>(_e99, _e103));
                    phi_3800_ = _e134;
                    if !(((_e128 & 2u) != 0u)) {
                        phi_3800_ = (round((_e134 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e140 = phi_3800_;
                    phi_3806_ = _e140;
                    if ((_e128 & 32u) != 0u) {
                        phi_3806_ = (_e140 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e145 = phi_3806_;
                    let _e149 = fma(_e145, _e120, ((vec2<f32>(_e107, _e111) * _e116) * vec2<f32>(-0.25f, -0.25f)));
                    let _e151 = ((_e128 & 16u) != 0u);
                    if _e151 {
                        let _e152 = _e124.xy;
                        let _e154 = (_e152 / _e120);
                        let _e157 = textureSampleGrad(global_4, global_5, (_e149 / _e152), (_e63 / _e154), (_e64 / _e154));
                        phi_6595_ = _e157;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e160 = phi_3923_;
                        let _e162 = phi_3925_;
                        let _e164 = phi_3927_;
                        local = _e162;
                        local_1 = _e160;
                        local_2 = _e162;
                        if (_e164 < select(1u, 2u, _e151)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e168 = vec2<i32>(floor(_e149));
                            let _e170 = vec2<i32>(_e124.xy);
                            let _e173 = (_e170.x - 1i);
                            let _e177 = (_e170.y - 1i);
                            let _e179 = (_e168 + vec2<i32>(0i, 1i));
                            let _e184 = (_e168 + vec2<i32>(1i, 0i));
                            let _e189 = (_e168 + vec2<i32>(1i, 1i));
                            let _e196 = textureLoad(global_4, vec3<i32>(clamp(_e168.x, 0i, _e173), clamp(_e168.y, 0i, _e177), 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(clamp(_e179.x, 0i, _e173), clamp(_e179.y, 0i, _e177), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(clamp(_e184.x, 0i, _e173), clamp(_e184.y, 0i, _e177), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(clamp(_e189.x, 0i, _e173), clamp(_e189.y, 0i, _e177), 0i).xy, 0i);
                            let _e207 = (_e149 - vec2<f32>(_e168));
                            let _e225 = mix((mix(_e196, _e202, vec4(_e207.x)) + ((_e199 - _e196) * _e207.y)), (mix(_e205, _e199, vec4((1f - _e207.x))) + ((_e202 - _e205) * (1f - _e207.y))), vec4(step(1f, (_e207.x + _e207.y))));
                            let _e226 = vec4((_e164 == 0u));
                            phi_3923_ = select(_e225, _e160, _e226);
                            phi_3925_ = select(_e162, _e225, _e226);
                            phi_3927_ = (_e164 + 1u);
                        }
                    }
                    if !(_e151) {
                        let _e356 = local_2;
                        phi_6579_ = _e356;
                    } else {
                        let _e234 = local;
                        let _e236 = local_1;
                        phi_6579_ = mix(_e234, _e236, vec4(fract(f32())));
                    }
                    let _e239 = phi_6579_;
                    phi_6594_ = _e239;
                    if ((_e128 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e239.x, _e239.y, _e239.z, select(0f, 1f, ((i32((round((_e239.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e256 = phi_6594_;
                    phi_6595_ = _e256;
                    break;
                }
            }
            let _e258 = phi_6595_;
            let _e262 = global.member[_e68].member;
            let _e266 = global.member[_e68].member_3;
            let _e268 = _e266.xyz;
            let _e271 = fma((_e262.xyz - _e268), _e258.xyz, _e268);
            let _e274 = fma(_e258.w, _e262.w, 0f);
            let _e277 = fma(2.0078433f, step(_e271.x, -0.50392157f), _e271.x);
            let _e283 = fma(2.0078433f, step(_e271.y, -0.50392157f), _e271.y);
            let _e289 = fma(2.0078433f, step(_e271.z, -0.50392157f), _e271.z);
            let _e294 = fma(2.0078433f, step(_e274, -0.50392157f), _e274);
            let _e297 = clamp(fma(-2.0078433f, step(1.5039216f, _e294), _e294), 0f, 1f);
            let _e298 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e277), _e277), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e283), _e283), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e289), _e289), 0f, 1f), _e297);
            let _e308 = vec4<f32>(_e298.x, _e298.y, _e298.z, 0.02745098f);
            let _e312 = global_3.member[_e60].member_4;
            phi_11528_ = _e308;
            if (_e312 > 0u) {
                let _e333 = (f32(((_e312 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e308, vec4<f32>((f32(((_e312 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e312 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e312 >> u32(8u)) & 255u)) * 0.003921569f), _e333), vec4(_e333));
            }
            let _e338 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e297);
            phi_11530_ = _e338;
            phi_11531_ = true;
            break;
        }
    }
    let _e340 = phi_11529_;
    let _e342 = phi_11530_;
    let _e344 = phi_11531_;
    if !(_e344) {
        discard;
    }
    global_10 = _e342;
    global_11 = _e340;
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
