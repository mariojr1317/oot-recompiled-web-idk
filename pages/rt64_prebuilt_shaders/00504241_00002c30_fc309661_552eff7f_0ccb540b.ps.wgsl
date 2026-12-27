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

    let _e59 = global_6;
    let _e60 = global_7;
    let _e61 = global_9;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e60);
            let _e65 = dpdy(_e60);
            let _e69 = global_3.member[_e61].member;
            if (_e59.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e74 = global_3.member[_e61].member_9;
            let _e78 = global_3.member[_e61].member_10;
            let _e82 = global_3.member[_e61].member_11;
            let _e86 = global_3.member[_e61].member_12;
            phi_692_ = _e60;
            if (_e82 >= _e74) {
                phi_692_ = clamp(_e60, vec2<f32>(_e74, _e78), vec2<f32>(_e82, _e86));
            }
            let _e92 = phi_692_;
            let _e96 = global_3.member[_e61].member_2;
            let _e100 = global_1.member[_e96].member_7;
            let _e104 = global_1.member[_e96].member_8;
            let _e108 = global_1.member[_e96].member_9;
            let _e112 = global_1.member[_e96].member_10;
            let _e113 = global_3.member[_e61].member_2;
            let _e117 = global_2.member[_e113].member;
            let _e121 = global_2.member[_e113].member_1;
            let _e125 = global_2.member[_e113].member_4;
            let _e129 = global_2.member[_e113].member_6;
            switch i32(0u) {
                default: {
                    let _e135 = ((_e92 * 1f) * vec2<f32>(_e100, _e104));
                    phi_3800_ = _e135;
                    if !(((_e129 & 2u) != 0u)) {
                        phi_3800_ = (round((_e135 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e141 = phi_3800_;
                    phi_3806_ = _e141;
                    if ((_e129 & 32u) != 0u) {
                        phi_3806_ = (_e141 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e146 = phi_3806_;
                    let _e150 = fma(_e146, _e121, ((vec2<f32>(_e108, _e112) * _e117) * vec2<f32>(-0.25f, -0.25f)));
                    let _e152 = ((_e129 & 16u) != 0u);
                    if _e152 {
                        let _e153 = _e125.xy;
                        let _e155 = (_e153 / _e121);
                        let _e158 = textureSampleGrad(global_4, global_5, (_e150 / _e153), (_e64 / _e155), (_e65 / _e155));
                        phi_6595_ = _e158;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e161 = phi_3923_;
                        let _e163 = phi_3925_;
                        let _e165 = phi_3927_;
                        local = _e163;
                        local_1 = _e161;
                        local_2 = _e163;
                        if (_e165 < select(1u, 2u, _e152)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e169 = vec2<i32>(floor(_e150));
                            let _e171 = vec2<i32>(_e125.xy);
                            let _e174 = (_e171.x - 1i);
                            let _e178 = (_e171.y - 1i);
                            let _e180 = (_e169 + vec2<i32>(0i, 1i));
                            let _e185 = (_e169 + vec2<i32>(1i, 0i));
                            let _e190 = (_e169 + vec2<i32>(1i, 1i));
                            let _e197 = textureLoad(global_4, vec3<i32>(clamp(_e169.x, 0i, _e174), clamp(_e169.y, 0i, _e178), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(clamp(_e180.x, 0i, _e174), clamp(_e180.y, 0i, _e178), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(clamp(_e185.x, 0i, _e174), clamp(_e185.y, 0i, _e178), 0i).xy, 0i);
                            let _e206 = textureLoad(global_4, vec3<i32>(clamp(_e190.x, 0i, _e174), clamp(_e190.y, 0i, _e178), 0i).xy, 0i);
                            let _e208 = (_e150 - vec2<f32>(_e169));
                            let _e226 = mix((mix(_e197, _e203, vec4(_e208.x)) + ((_e200 - _e197) * _e208.y)), (mix(_e206, _e200, vec4((1f - _e208.x))) + ((_e203 - _e206) * (1f - _e208.y))), vec4(step(1f, (_e208.x + _e208.y))));
                            let _e227 = vec4((_e165 == 0u));
                            phi_3923_ = select(_e226, _e161, _e227);
                            phi_3925_ = select(_e163, _e226, _e227);
                            phi_3927_ = (_e165 + 1u);
                        }
                    }
                    if !(_e152) {
                        let _e363 = local_2;
                        phi_6579_ = _e363;
                    } else {
                        let _e235 = local;
                        let _e237 = local_1;
                        phi_6579_ = mix(_e235, _e237, vec4(fract(f32())));
                    }
                    let _e240 = phi_6579_;
                    phi_6594_ = _e240;
                    if ((_e129 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e240.x, _e240.y, _e240.z, select(0f, 1f, ((i32((round((_e240.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e257 = phi_6594_;
                    phi_6595_ = _e257;
                    break;
                }
            }
            let _e259 = phi_6595_;
            let _e263 = global.member[_e69].member;
            let _e267 = global.member[_e69].member_3;
            let _e269 = _e267.xyz;
            let _e272 = fma((_e263.xyz - _e269), _e259.xyz, _e269);
            let _e275 = fma(_e259.w, _e263.w, 0f);
            let _e278 = fma(2.0078433f, step(_e272.x, -0.50392157f), _e272.x);
            let _e284 = fma(2.0078433f, step(_e272.y, -0.50392157f), _e272.y);
            let _e290 = fma(2.0078433f, step(_e272.z, -0.50392157f), _e272.z);
            let _e295 = fma(2.0078433f, step(_e275, -0.50392157f), _e275);
            let _e298 = clamp(fma(-2.0078433f, step(1.5039216f, _e295), _e295), 0f, 1f);
            let _e303 = global.member[_e69].member_5[3i];
            if (_e298 < _e303) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e305 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e278), _e278), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e284), _e284), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f), _e298);
            let _e315 = vec4<f32>(_e305.x, _e305.y, _e305.z, 0.02745098f);
            let _e319 = global_3.member[_e61].member_4;
            phi_11528_ = _e315;
            if (_e319 > 0u) {
                let _e340 = (f32(((_e319 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e315, vec4<f32>((f32(((_e319 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e319 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e319 >> u32(8u)) & 255u)) * 0.003921569f), _e340), vec4(_e340));
            }
            let _e345 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e298);
            phi_11530_ = _e345;
            phi_11531_ = true;
            break;
        }
    }
    let _e347 = phi_11529_;
    let _e349 = phi_11530_;
    let _e351 = phi_11531_;
    if !(_e351) {
        discard;
    }
    global_10 = _e349;
    global_11 = _e347;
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
