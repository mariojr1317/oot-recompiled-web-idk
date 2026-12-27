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

    let _e65 = global_6;
    let _e66 = global_7;
    let _e67 = global_8;
    let _e68 = global_9;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e66);
            let _e72 = dpdy(_e66);
            let _e76 = global_3.member[_e68].member;
            if (_e65.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e81 = global_3.member[_e68].member_2;
            let _e85 = global_1.member[_e81].member_7;
            let _e89 = global_1.member[_e81].member_8;
            let _e93 = global_1.member[_e81].member_9;
            let _e97 = global_1.member[_e81].member_10;
            let _e98 = global_3.member[_e68].member_2;
            let _e102 = global_2.member[_e98].member;
            let _e106 = global_2.member[_e98].member_1;
            let _e110 = global_2.member[_e98].member_4;
            let _e114 = global_2.member[_e98].member_6;
            switch i32(0u) {
                default: {
                    let _e120 = ((_e66 * 1f) * vec2<f32>(_e85, _e89));
                    phi_3800_ = _e120;
                    if !(((_e114 & 2u) != 0u)) {
                        phi_3800_ = (round((_e120 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e126 = phi_3800_;
                    phi_3806_ = _e126;
                    if ((_e114 & 32u) != 0u) {
                        phi_3806_ = (_e126 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e131 = phi_3806_;
                    let _e135 = fma(_e131, _e106, ((vec2<f32>(_e93, _e97) * _e102) * vec2<f32>(-0.25f, -0.25f)));
                    let _e137 = ((_e114 & 16u) != 0u);
                    if _e137 {
                        let _e138 = _e110.xy;
                        let _e140 = (_e138 / _e106);
                        let _e143 = textureSampleGrad(global_4, global_5, (_e135 / _e138), (_e71 / _e140), (_e72 / _e140));
                        phi_6595_ = _e143;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e146 = phi_3923_;
                        let _e148 = phi_3925_;
                        let _e150 = phi_3927_;
                        local = _e148;
                        local_1 = _e146;
                        local_2 = _e148;
                        if (_e150 < select(1u, 2u, _e137)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e154 = vec2<i32>(floor(_e135));
                            let _e156 = vec2<i32>(_e110.xy);
                            let _e157 = (vec2<i32>(2i, 2i) * _e156);
                            let _e160 = (((_e154 % _e157) + _e157) % _e157);
                            let _e162 = (_e157 - vec2<i32>(1i, 1i));
                            let _e164 = select((_e162 - _e160), _e160, (_e160 < _e156));
                            let _e168 = ((((_e154 + vec2<i32>(0i, 1i)) % _e157) + _e157) % _e157);
                            let _e171 = select((_e162 - _e168), _e168, (_e168 < _e156));
                            let _e175 = ((((_e154 + vec2<i32>(1i, 0i)) % _e157) + _e157) % _e157);
                            let _e178 = select((_e162 - _e175), _e175, (_e175 < _e156));
                            let _e182 = ((((_e154 + vec2<i32>(1i, 1i)) % _e157) + _e157) % _e157);
                            let _e185 = select((_e162 - _e182), _e182, (_e182 < _e156));
                            let _e190 = textureLoad(global_4, vec3<i32>(_e164.x, _e164.y, 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(_e171.x, _e171.y, 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(_e178.x, _e178.y, 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(_e185.x, _e185.y, 0i).xy, 0i);
                            let _e207 = (_e135 - vec2<f32>(_e154));
                            let _e225 = mix((mix(_e190, _e200, vec4(_e207.x)) + ((_e195 - _e190) * _e207.y)), (mix(_e205, _e195, vec4((1f - _e207.x))) + ((_e200 - _e205) * (1f - _e207.y))), vec4(step(1f, (_e207.x + _e207.y))));
                            let _e226 = vec4((_e150 == 0u));
                            phi_3923_ = select(_e225, _e146, _e226);
                            phi_3925_ = select(_e148, _e225, _e226);
                            phi_3927_ = (_e150 + 1u);
                        }
                    }
                    if !(_e137) {
                        let _e386 = local_2;
                        phi_6579_ = _e386;
                    } else {
                        let _e234 = local;
                        let _e236 = local_1;
                        phi_6579_ = mix(_e234, _e236, vec4(fract(f32())));
                    }
                    let _e239 = phi_6579_;
                    phi_6594_ = _e239;
                    if ((_e114 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e239.x, _e239.y, _e239.z, select(0f, 1f, ((i32((round((_e239.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e256 = phi_6594_;
                    phi_6595_ = _e256;
                    break;
                }
            }
            let _e258 = phi_6595_;
            let _e262 = global.member[_e76].member;
            let _e266 = global.member[_e76].member_3;
            let _e269 = fma(_e258.xyz, _e67.xyz, vec3<f32>(0f, 0f, 0f));
            let _e272 = fma(_e258.w, _e266.w, 0f);
            let _e274 = fma(2.0078433f, step(_e272, -0.50392157f), _e272);
            let _e279 = fma(2.0078433f, step(_e269.x, -1.0039216f), _e269.x);
            let _e284 = fma(2.0078433f, step(_e269.y, -1.0039216f), _e269.y);
            let _e289 = fma(2.0078433f, step(_e269.z, -1.0039216f), _e269.z);
            let _e295 = fma(_e262.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e279), _e279), fma(-2.0078433f, step(1.0039216f, _e284), _e284), fma(-2.0078433f, step(1.0039216f, _e289), _e289), fma(-2.0078433f, step(1.5039216f, _e274), _e274)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e298 = fma(2.0078433f, step(_e295.x, -0.50392157f), _e295.x);
            let _e304 = fma(2.0078433f, step(_e295.y, -0.50392157f), _e295.y);
            let _e310 = fma(2.0078433f, step(_e295.z, -0.50392157f), _e295.z);
            let _e318 = global.member[_e76].member_4;
            let _e329 = ((((_e318.xyz * _e67.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e298), _e298), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e304), _e304), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e310), _e310), 0f, 1f), f32()).xyz * (1f - _e67.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e333 = vec4<f32>(_e329.x, _e329.y, _e329.z, 1f);
            let _e339 = vec4<f32>(_e333.x, _e333.y, _e333.z, min(0.03137255f, 0.02745098f));
            let _e343 = global_3.member[_e68].member_4;
            phi_11528_ = _e339;
            if (_e343 > 0u) {
                let _e364 = (f32(((_e343 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e339, vec4<f32>((f32(((_e343 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e343 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e343 >> u32(8u)) & 255u)) * 0.003921569f), _e364), vec4(_e364));
            }
            let _e369 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e369;
            phi_11531_ = true;
            break;
        }
    }
    let _e371 = phi_11529_;
    let _e373 = phi_11530_;
    let _e375 = phi_11531_;
    if !(_e375) {
        discard;
    }
    global_10 = _e373;
    global_11 = _e371;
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
