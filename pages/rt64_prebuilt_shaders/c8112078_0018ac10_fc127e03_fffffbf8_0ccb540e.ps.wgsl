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
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e60 = global_6;
    let _e61 = global_7;
    let _e62 = global_8;
    let _e63 = global_9;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e61);
            let _e67 = dpdy(_e61);
            let _e71 = global_3.member[_e63].member;
            if (_e60.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_7;
            let _e84 = global_1.member[_e76].member_8;
            let _e88 = global_1.member[_e76].member_9;
            let _e92 = global_1.member[_e76].member_10;
            let _e93 = global_3.member[_e63].member_2;
            let _e97 = global_2.member[_e93].member;
            let _e101 = global_2.member[_e93].member_1;
            let _e105 = global_2.member[_e93].member_4;
            let _e109 = global_2.member[_e93].member_6;
            switch i32(0u) {
                default: {
                    let _e115 = ((_e61 * 1f) * vec2<f32>(_e80, _e84));
                    phi_3800_ = _e115;
                    if !(((_e109 & 2u) != 0u)) {
                        phi_3800_ = (round((_e115 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e121 = phi_3800_;
                    phi_3806_ = _e121;
                    if ((_e109 & 32u) != 0u) {
                        phi_3806_ = (_e121 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e126 = phi_3806_;
                    let _e130 = fma(_e126, _e101, ((vec2<f32>(_e88, _e92) * _e97) * vec2<f32>(-0.25f, -0.25f)));
                    let _e132 = ((_e109 & 16u) != 0u);
                    if _e132 {
                        let _e133 = _e105.xy;
                        let _e135 = (_e133 / _e101);
                        let _e138 = textureSampleGrad(global_4, global_5, (_e130 / _e133), (_e66 / _e135), (_e67 / _e135));
                        phi_6595_ = _e138;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e141 = phi_3923_;
                        let _e143 = phi_3925_;
                        let _e145 = phi_3927_;
                        local = _e143;
                        local_1 = _e141;
                        local_2 = _e143;
                        if (_e145 < select(1u, 2u, _e132)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e149 = vec2<i32>(floor(_e130));
                            let _e151 = vec2<i32>(_e105.xy);
                            let _e154 = (_e151.x - 1i);
                            let _e158 = (_e151.y - 1i);
                            let _e160 = (_e149 + vec2<i32>(0i, 1i));
                            let _e165 = (_e149 + vec2<i32>(1i, 0i));
                            let _e170 = (_e149 + vec2<i32>(1i, 1i));
                            let _e177 = textureLoad(global_4, vec3<i32>(clamp(_e149.x, 0i, _e154), clamp(_e149.y, 0i, _e158), 0i).xy, 0i);
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e160.x, 0i, _e154), clamp(_e160.y, 0i, _e158), 0i).xy, 0i);
                            let _e183 = textureLoad(global_4, vec3<i32>(clamp(_e165.x, 0i, _e154), clamp(_e165.y, 0i, _e158), 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(clamp(_e170.x, 0i, _e154), clamp(_e170.y, 0i, _e158), 0i).xy, 0i);
                            let _e188 = (_e130 - vec2<f32>(_e149));
                            let _e206 = mix((mix(_e177, _e183, vec4(_e188.x)) + ((_e180 - _e177) * _e188.y)), (mix(_e186, _e180, vec4((1f - _e188.x))) + ((_e183 - _e186) * (1f - _e188.y))), vec4(step(1f, (_e188.x + _e188.y))));
                            let _e207 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e206, _e141, _e207);
                            phi_3925_ = select(_e143, _e206, _e207);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e349 = local_2;
                        phi_6579_ = _e349;
                    } else {
                        let _e215 = local;
                        let _e217 = local_1;
                        phi_6579_ = mix(_e215, _e217, vec4(fract(f32())));
                    }
                    let _e220 = phi_6579_;
                    phi_6595_ = _e220;
                    break;
                }
            }
            let _e222 = phi_6595_;
            let _e226 = global.member[_e71].member;
            let _e230 = global.member[_e71].member_3;
            let _e233 = fma(_e222.xyz, _e62.xyz, vec3<f32>(0f, 0f, 0f));
            let _e235 = fma(0f, 0f, _e230.w);
            let _e237 = fma(2.0078433f, step(_e235, -0.50392157f), _e235);
            let _e242 = fma(2.0078433f, step(_e233.x, -0.50392157f), _e233.x);
            let _e247 = fma(2.0078433f, step(_e233.y, -0.50392157f), _e233.y);
            let _e252 = fma(2.0078433f, step(_e233.z, -0.50392157f), _e233.z);
            let _e258 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e242), _e242), fma(-2.0078433f, step(1.5039216f, _e247), _e247), fma(-2.0078433f, step(1.5039216f, _e252), _e252), fma(-2.0078433f, step(1.5039216f, _e237), _e237)).xyz, _e226.xyz, vec3<f32>(0f, 0f, 0f));
            let _e261 = fma(2.0078433f, step(_e258.x, -0.50392157f), _e258.x);
            let _e267 = fma(2.0078433f, step(_e258.y, -0.50392157f), _e258.y);
            let _e273 = fma(2.0078433f, step(_e258.z, -0.50392157f), _e258.z);
            let _e281 = global.member[_e71].member_4;
            let _e292 = ((((_e281.xyz * _e62.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e261), _e261), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e267), _e267), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), f32()).xyz * (1f - _e62.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e296 = vec4<f32>(_e292.x, _e292.y, _e292.z, 1f);
            let _e302 = vec4<f32>(_e296.x, _e296.y, _e296.z, min(0.03137255f, 0.02745098f));
            let _e306 = global_3.member[_e63].member_4;
            phi_11528_ = _e302;
            if (_e306 > 0u) {
                let _e327 = (f32(((_e306 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e302, vec4<f32>((f32(((_e306 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e306 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e306 >> u32(8u)) & 255u)) * 0.003921569f), _e327), vec4(_e327));
            }
            let _e332 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e332;
            phi_11531_ = true;
            break;
        }
    }
    let _e334 = phi_11529_;
    let _e336 = phi_11530_;
    let _e338 = phi_11531_;
    if !(_e338) {
        discard;
    }
    global_10 = _e336;
    global_11 = _e334;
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
