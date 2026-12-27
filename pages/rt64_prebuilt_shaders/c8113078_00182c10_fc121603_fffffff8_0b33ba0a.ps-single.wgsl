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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e59 = global_6;
    let _e60 = global_7;
    let _e61 = global_8;
    let _e62 = global_9;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e60);
            let _e66 = dpdy(_e60);
            let _e70 = global_3.member[_e62].member;
            if (_e59.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_2;
            let _e79 = global_1.member[_e75].member_7;
            let _e83 = global_1.member[_e75].member_8;
            let _e87 = global_1.member[_e75].member_9;
            let _e91 = global_1.member[_e75].member_10;
            let _e92 = global_3.member[_e62].member_2;
            let _e96 = global_2.member[_e92].member;
            let _e100 = global_2.member[_e92].member_1;
            let _e104 = global_2.member[_e92].member_4;
            let _e108 = global_2.member[_e92].member_6;
            switch i32(0u) {
                default: {
                    let _e114 = ((_e60 * 1f) * vec2<f32>(_e79, _e83));
                    phi_3800_ = _e114;
                    if !(((_e108 & 2u) != 0u)) {
                        phi_3800_ = (round((_e114 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e120 = phi_3800_;
                    phi_3806_ = _e120;
                    if ((_e108 & 32u) != 0u) {
                        phi_3806_ = (_e120 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e125 = phi_3806_;
                    let _e129 = fma(_e125, _e100, ((vec2<f32>(_e87, _e91) * _e96) * vec2<f32>(-0.25f, -0.25f)));
                    let _e131 = ((_e108 & 16u) != 0u);
                    if _e131 {
                        let _e132 = _e104.xy;
                        let _e134 = (_e132 / _e100);
                        let _e137 = textureSampleGrad(global_4, global_5, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
                        phi_6595_ = _e137;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e140 = phi_3923_;
                        let _e142 = phi_3925_;
                        let _e144 = phi_3927_;
                        local = _e142;
                        local_1 = _e140;
                        local_2 = _e142;
                        if (_e144 < select(1u, 2u, _e131)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e148 = vec2<i32>(floor(_e129));
                            let _e150 = vec2<i32>(_e104.xy);
                            let _e151 = (vec2<i32>(2i, 1i) * _e150);
                            let _e154 = (((_e148 % _e151) + _e151) % _e151);
                            let _e156 = (_e151 - vec2<i32>(1i, 1i));
                            let _e162 = (_e150.y - 1i);
                            let _e164 = (_e148 + vec2<i32>(0i, 1i));
                            let _e167 = (((_e164 % _e151) + _e151) % _e151);
                            let _e174 = (_e148 + vec2<i32>(1i, 0i));
                            let _e177 = (((_e174 % _e151) + _e151) % _e151);
                            let _e184 = (_e148 + vec2<i32>(1i, 1i));
                            let _e187 = (((_e184 % _e151) + _e151) % _e151);
                            let _e196 = textureLoad(global_4, vec3<i32>(select((_e156 - _e154), _e154, (_e154 < _e150)).x, clamp(_e148.y, 0i, _e162), 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(select((_e156 - _e167), _e167, (_e167 < _e150)).x, clamp(_e164.y, 0i, _e162), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e156 - _e177), _e177, (_e177 < _e150)).x, clamp(_e174.y, 0i, _e162), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(select((_e156 - _e187), _e187, (_e187 < _e150)).x, clamp(_e184.y, 0i, _e162), 0i).xy, 0i);
                            let _e207 = (_e129 - vec2<f32>(_e148));
                            let _e225 = mix((mix(_e196, _e202, vec4(_e207.x)) + ((_e199 - _e196) * _e207.y)), (mix(_e205, _e199, vec4((1f - _e207.x))) + ((_e202 - _e205) * (1f - _e207.y))), vec4(step(1f, (_e207.x + _e207.y))));
                            let _e226 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e225, _e140, _e226);
                            phi_3925_ = select(_e142, _e225, _e226);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e388 = local_2;
                        phi_6579_ = _e388;
                    } else {
                        let _e234 = local;
                        let _e236 = local_1;
                        phi_6579_ = mix(_e234, _e236, vec4(fract(f32())));
                    }
                    let _e239 = phi_6579_;
                    phi_6594_ = _e239;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e239.x, _e239.y, _e239.z, select(0f, 1f, ((i32((round((_e239.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e256 = phi_6594_;
                    phi_6595_ = _e256;
                    break;
                }
            }
            let _e258 = phi_6595_;
            let _e262 = global.member[_e70].member;
            let _e265 = fma(_e258.xyz, _e61.xyz, vec3<f32>(0f, 0f, 0f));
            let _e268 = fma(_e258.w, _e262.w, 0f);
            let _e270 = fma(2.0078433f, step(_e268, -0.50392157f), _e268);
            let _e272 = fma(-2.0078433f, step(1.5039216f, _e270), _e270);
            let _e275 = fma(2.0078433f, step(_e265.x, -0.50392157f), _e265.x);
            let _e280 = fma(2.0078433f, step(_e265.y, -0.50392157f), _e265.y);
            let _e285 = fma(2.0078433f, step(_e265.z, -0.50392157f), _e265.z);
            let _e291 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e275), _e275), fma(-2.0078433f, step(1.5039216f, _e280), _e280), fma(-2.0078433f, step(1.5039216f, _e285), _e285), _e272).xyz, _e262.xyz, vec3<f32>(0f, 0f, 0f));
            let _e292 = fma(0f, 0f, _e272);
            let _e295 = fma(2.0078433f, step(_e291.x, -0.50392157f), _e291.x);
            let _e301 = fma(2.0078433f, step(_e291.y, -0.50392157f), _e291.y);
            let _e307 = fma(2.0078433f, step(_e291.z, -0.50392157f), _e291.z);
            let _e312 = fma(2.0078433f, step(_e292, -0.50392157f), _e292);
            let _e317 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e312), _e312), 0f, 1f));
            if (_e317 < 0.003921569f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e322 = global.member[_e70].member_4;
            let _e333 = ((((_e322.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e295), _e295), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e301), _e301), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e307), _e307), 0f, 1f), _e312).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e337 = vec4<f32>(_e333.x, _e333.y, _e333.z, 1f);
            let _e343 = vec4<f32>(_e337.x, _e337.y, _e337.z, min(_e317, 0.02745098f));
            let _e347 = global_3.member[_e62].member_4;
            phi_11533_ = _e343;
            if (_e347 > 0u) {
                let _e368 = (f32(((_e347 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e343, vec4<f32>((f32(((_e347 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(8u)) & 255u)) * 0.003921569f), _e368), vec4(_e368));
            }
            let _e373 = phi_11533_;
            phi_11534_ = _e373;
            phi_11535_ = true;
            break;
        }
    }
    let _e375 = phi_11534_;
    let _e377 = phi_11535_;
    if !(_e377) {
        discard;
    }
    global_10 = _e375;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e9 = global_10;
    return _e9;
}
