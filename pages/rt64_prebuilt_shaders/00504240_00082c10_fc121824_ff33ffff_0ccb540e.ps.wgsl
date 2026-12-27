enable dual_source_blending;

struct type_8 {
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

struct type_10 {
    member: array<type_8>,
}

struct type_14 {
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

struct type_16 {
    member: array<type_14>,
}

struct type_18 {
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

struct type_20 {
    member: array<type_18>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(3)
var<storage> global: type_10;
@group(0) @binding(4)
var<storage> global_1: type_16;
@group(0) @binding(5)
var<storage> global_2: type_20;
@group(1) @binding(0)
var global_3: texture_2d<f32>;
@group(1) @binding(8)
var global_4: sampler;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;
var<private> global_10: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e56 = global_5;
    let _e57 = global_6;
    let _e58 = global_7;
    let _e59 = global_8;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e57);
            let _e63 = dpdy(_e57);
            if (_e56.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e68 = global_2.member[_e59].member_2;
            let _e72 = global.member[_e68].member_7;
            let _e76 = global.member[_e68].member_8;
            let _e80 = global.member[_e68].member_9;
            let _e84 = global.member[_e68].member_10;
            let _e85 = global_2.member[_e59].member_2;
            let _e89 = global_1.member[_e85].member;
            let _e93 = global_1.member[_e85].member_1;
            let _e97 = global_1.member[_e85].member_4;
            let _e101 = global_1.member[_e85].member_6;
            switch i32(0u) {
                default: {
                    let _e107 = ((_e57 * 1f) * vec2<f32>(_e72, _e76));
                    phi_3800_ = _e107;
                    if !(((_e101 & 2u) != 0u)) {
                        phi_3800_ = (round((_e107 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e113 = phi_3800_;
                    phi_3806_ = _e113;
                    if ((_e101 & 32u) != 0u) {
                        phi_3806_ = (_e113 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e118 = phi_3806_;
                    let _e122 = fma(_e118, _e93, ((vec2<f32>(_e80, _e84) * _e89) * vec2<f32>(-0.25f, -0.25f)));
                    let _e124 = ((_e101 & 16u) != 0u);
                    if _e124 {
                        let _e125 = _e97.xy;
                        let _e127 = (_e125 / _e93);
                        let _e130 = textureSampleGrad(global_3, global_4, (_e122 / _e125), (_e62 / _e127), (_e63 / _e127));
                        phi_6595_ = _e130;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e133 = phi_3923_;
                        let _e135 = phi_3925_;
                        let _e137 = phi_3927_;
                        local = _e135;
                        local_1 = _e133;
                        local_2 = _e135;
                        if (_e137 < select(1u, 2u, _e124)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e141 = vec2<i32>(floor(_e122));
                            let _e143 = vec2<i32>(_e97.xy);
                            let _e146 = (_e143.x - 1i);
                            let _e150 = (_e143.y - 1i);
                            let _e152 = (_e141 + vec2<i32>(0i, 1i));
                            let _e157 = (_e141 + vec2<i32>(1i, 0i));
                            let _e162 = (_e141 + vec2<i32>(1i, 1i));
                            let _e169 = textureLoad(global_3, vec3<i32>(clamp(_e141.x, 0i, _e146), clamp(_e141.y, 0i, _e150), 0i).xy, 0i);
                            let _e172 = textureLoad(global_3, vec3<i32>(clamp(_e152.x, 0i, _e146), clamp(_e152.y, 0i, _e150), 0i).xy, 0i);
                            let _e175 = textureLoad(global_3, vec3<i32>(clamp(_e157.x, 0i, _e146), clamp(_e157.y, 0i, _e150), 0i).xy, 0i);
                            let _e178 = textureLoad(global_3, vec3<i32>(clamp(_e162.x, 0i, _e146), clamp(_e162.y, 0i, _e150), 0i).xy, 0i);
                            let _e180 = (_e122 - vec2<f32>(_e141));
                            let _e198 = mix((mix(_e169, _e175, vec4(_e180.x)) + ((_e172 - _e169) * _e180.y)), (mix(_e178, _e172, vec4((1f - _e180.x))) + ((_e175 - _e178) * (1f - _e180.y))), vec4(step(1f, (_e180.x + _e180.y))));
                            let _e199 = vec4((_e137 == 0u));
                            phi_3923_ = select(_e198, _e133, _e199);
                            phi_3925_ = select(_e135, _e198, _e199);
                            phi_3927_ = (_e137 + 1u);
                        }
                    }
                    if !(_e124) {
                        let _e318 = local_2;
                        phi_6579_ = _e318;
                    } else {
                        let _e207 = local;
                        let _e209 = local_1;
                        phi_6579_ = mix(_e207, _e209, vec4(fract(f32())));
                    }
                    let _e212 = phi_6579_;
                    phi_6594_ = _e212;
                    if ((_e101 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e212.x, _e212.y, _e212.z, select(0f, 1f, ((i32((round((_e212.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e229 = phi_6594_;
                    phi_6595_ = _e229;
                    break;
                }
            }
            let _e231 = phi_6595_;
            let _e234 = fma(_e231.xyz, _e58.xyz, vec3<f32>(0f, 0f, 0f));
            let _e237 = fma(_e231.w, _e58.w, 0f);
            let _e240 = fma(2.0078433f, step(_e234.x, -0.50392157f), _e234.x);
            let _e246 = fma(2.0078433f, step(_e234.y, -0.50392157f), _e234.y);
            let _e252 = fma(2.0078433f, step(_e234.z, -0.50392157f), _e234.z);
            let _e257 = fma(2.0078433f, step(_e237, -0.50392157f), _e237);
            let _e260 = clamp(fma(-2.0078433f, step(1.5039216f, _e257), _e257), 0f, 1f);
            let _e261 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e240), _e240), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e246), _e246), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e252), _e252), 0f, 1f), _e260);
            let _e271 = vec4<f32>(_e261.x, _e261.y, _e261.z, 0.02745098f);
            let _e275 = global_2.member[_e59].member_4;
            phi_11528_ = _e271;
            if (_e275 > 0u) {
                let _e296 = (f32(((_e275 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e271, vec4<f32>((f32(((_e275 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e275 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e275 >> u32(8u)) & 255u)) * 0.003921569f), _e296), vec4(_e296));
            }
            let _e301 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e260);
            phi_11530_ = _e301;
            phi_11531_ = true;
            break;
        }
    }
    let _e303 = phi_11529_;
    let _e305 = phi_11530_;
    let _e307 = phi_11531_;
    if !(_e307) {
        discard;
    }
    global_9 = _e305;
    global_10 = _e303;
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
