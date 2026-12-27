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
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e57 = global_6;
    let _e58 = global_7;
    let _e59 = global_9;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e58);
            let _e63 = dpdy(_e58);
            let _e67 = global_3.member[_e59].member;
            if (_e57.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e72 = global_3.member[_e59].member_2;
            let _e76 = global_1.member[_e72].member_7;
            let _e80 = global_1.member[_e72].member_8;
            let _e84 = global_1.member[_e72].member_9;
            let _e88 = global_1.member[_e72].member_10;
            let _e89 = global_3.member[_e59].member_2;
            let _e93 = global_2.member[_e89].member;
            let _e97 = global_2.member[_e89].member_1;
            let _e101 = global_2.member[_e89].member_4;
            let _e105 = global_2.member[_e89].member_6;
            switch i32(0u) {
                default: {
                    let _e111 = ((_e58 * 1f) * vec2<f32>(_e76, _e80));
                    phi_3800_ = _e111;
                    if !(((_e105 & 2u) != 0u)) {
                        phi_3800_ = (round((_e111 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e117 = phi_3800_;
                    phi_3806_ = _e117;
                    if ((_e105 & 32u) != 0u) {
                        phi_3806_ = (_e117 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e122 = phi_3806_;
                    let _e126 = fma(_e122, _e97, ((vec2<f32>(_e84, _e88) * _e93) * vec2<f32>(-0.25f, -0.25f)));
                    let _e128 = ((_e105 & 16u) != 0u);
                    if _e128 {
                        let _e129 = _e101.xy;
                        let _e131 = (_e129 / _e97);
                        let _e134 = textureSampleGrad(global_4, global_5, (_e126 / _e129), (_e62 / _e131), (_e63 / _e131));
                        phi_6595_ = _e134;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e137 = phi_3923_;
                        let _e139 = phi_3925_;
                        let _e141 = phi_3927_;
                        local = _e139;
                        local_1 = _e137;
                        local_2 = _e139;
                        if (_e141 < select(1u, 2u, _e128)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e145 = vec2<i32>(floor(_e126));
                            let _e147 = vec2<i32>(_e101.xy);
                            let _e148 = (vec2<i32>(1i, 1i) * _e147);
                            let _e151 = (((_e145 % _e148) + _e148) % _e148);
                            let _e153 = (_e148 - vec2<i32>(1i, 1i));
                            let _e159 = (_e147.y - 1i);
                            let _e161 = (_e145 + vec2<i32>(0i, 1i));
                            let _e164 = (((_e161 % _e148) + _e148) % _e148);
                            let _e171 = (_e145 + vec2<i32>(1i, 0i));
                            let _e174 = (((_e171 % _e148) + _e148) % _e148);
                            let _e181 = (_e145 + vec2<i32>(1i, 1i));
                            let _e184 = (((_e181 % _e148) + _e148) % _e148);
                            let _e193 = textureLoad(global_4, vec3<i32>(select((_e153 - _e151), _e151, (_e151 < _e147)).x, clamp(_e145.y, 0i, _e159), 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(select((_e153 - _e164), _e164, (_e164 < _e147)).x, clamp(_e161.y, 0i, _e159), 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(select((_e153 - _e174), _e174, (_e174 < _e147)).x, clamp(_e171.y, 0i, _e159), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e153 - _e184), _e184, (_e184 < _e147)).x, clamp(_e181.y, 0i, _e159), 0i).xy, 0i);
                            let _e204 = (_e126 - vec2<f32>(_e145));
                            let _e222 = mix((mix(_e193, _e199, vec4(_e204.x)) + ((_e196 - _e193) * _e204.y)), (mix(_e202, _e196, vec4((1f - _e204.x))) + ((_e199 - _e202) * (1f - _e204.y))), vec4(step(1f, (_e204.x + _e204.y))));
                            let _e223 = vec4((_e141 == 0u));
                            phi_3923_ = select(_e222, _e137, _e223);
                            phi_3925_ = select(_e139, _e222, _e223);
                            phi_3927_ = (_e141 + 1u);
                        }
                    }
                    if !(_e128) {
                        let _e351 = local_2;
                        phi_6579_ = _e351;
                    } else {
                        let _e231 = local;
                        let _e233 = local_1;
                        phi_6579_ = mix(_e231, _e233, vec4(fract(f32())));
                    }
                    let _e236 = phi_6579_;
                    phi_6594_ = _e236;
                    if ((_e105 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e236.x, _e236.y, _e236.z, select(0f, 1f, ((i32((round((_e236.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e253 = phi_6594_;
                    phi_6595_ = _e253;
                    break;
                }
            }
            let _e255 = phi_6595_;
            let _e259 = global.member[_e67].member;
            let _e263 = global.member[_e67].member_3;
            let _e265 = _e263.xyz;
            let _e268 = fma((_e259.xyz - _e265), _e255.xyz, _e265);
            let _e270 = fma(0f, 0f, _e255.w);
            let _e273 = fma(2.0078433f, step(_e268.x, -0.50392157f), _e268.x);
            let _e279 = fma(2.0078433f, step(_e268.y, -0.50392157f), _e268.y);
            let _e285 = fma(2.0078433f, step(_e268.z, -0.50392157f), _e268.z);
            let _e290 = fma(2.0078433f, step(_e270, -0.50392157f), _e270);
            let _e293 = clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f);
            let _e294 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e285), _e285), 0f, 1f), _e293);
            let _e304 = vec4<f32>(_e294.x, _e294.y, _e294.z, 0.02745098f);
            let _e308 = global_3.member[_e59].member_4;
            phi_11528_ = _e304;
            if (_e308 > 0u) {
                let _e329 = (f32(((_e308 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e304, vec4<f32>((f32(((_e308 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e308 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e308 >> u32(8u)) & 255u)) * 0.003921569f), _e329), vec4(_e329));
            }
            let _e334 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e293);
            phi_11530_ = _e334;
            phi_11531_ = true;
            break;
        }
    }
    let _e336 = phi_11529_;
    let _e338 = phi_11530_;
    let _e340 = phi_11531_;
    if !(_e340) {
        discard;
    }
    global_10 = _e338;
    global_11 = _e336;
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
