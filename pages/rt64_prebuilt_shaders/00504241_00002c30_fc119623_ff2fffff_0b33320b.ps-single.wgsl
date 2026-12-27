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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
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
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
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
                            let _e171 = (vec2<i32>(2i, 1i) * _e170);
                            let _e174 = (((_e168 % _e171) + _e171) % _e171);
                            let _e176 = (_e171 - vec2<i32>(1i, 1i));
                            let _e182 = (_e170.y - 1i);
                            let _e184 = (_e168 + vec2<i32>(0i, 1i));
                            let _e187 = (((_e184 % _e171) + _e171) % _e171);
                            let _e194 = (_e168 + vec2<i32>(1i, 0i));
                            let _e197 = (((_e194 % _e171) + _e171) % _e171);
                            let _e204 = (_e168 + vec2<i32>(1i, 1i));
                            let _e207 = (((_e204 % _e171) + _e171) % _e171);
                            let _e216 = textureLoad(global_4, vec3<i32>(select((_e176 - _e174), _e174, (_e174 < _e170)).x, clamp(_e168.y, 0i, _e182), 0i).xy, 0i);
                            let _e219 = textureLoad(global_4, vec3<i32>(select((_e176 - _e187), _e187, (_e187 < _e170)).x, clamp(_e184.y, 0i, _e182), 0i).xy, 0i);
                            let _e222 = textureLoad(global_4, vec3<i32>(select((_e176 - _e197), _e197, (_e197 < _e170)).x, clamp(_e194.y, 0i, _e182), 0i).xy, 0i);
                            let _e225 = textureLoad(global_4, vec3<i32>(select((_e176 - _e207), _e207, (_e207 < _e170)).x, clamp(_e204.y, 0i, _e182), 0i).xy, 0i);
                            let _e227 = (_e149 - vec2<f32>(_e168));
                            let _e245 = mix((mix(_e216, _e222, vec4(_e227.x)) + ((_e219 - _e216) * _e227.y)), (mix(_e225, _e219, vec4((1f - _e227.x))) + ((_e222 - _e225) * (1f - _e227.y))), vec4(step(1f, (_e227.x + _e227.y))));
                            let _e246 = vec4((_e164 == 0u));
                            phi_3923_ = select(_e245, _e160, _e246);
                            phi_3925_ = select(_e162, _e245, _e246);
                            phi_3927_ = (_e164 + 1u);
                        }
                    }
                    if !(_e151) {
                        let _e369 = local_2;
                        phi_6579_ = _e369;
                    } else {
                        let _e254 = local;
                        let _e256 = local_1;
                        phi_6579_ = mix(_e254, _e256, vec4(fract(f32())));
                    }
                    let _e259 = phi_6579_;
                    phi_6594_ = _e259;
                    if ((_e128 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e259.x, _e259.y, _e259.z, select(0f, 1f, ((i32((round((_e259.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e276 = phi_6594_;
                    phi_6595_ = _e276;
                    break;
                }
            }
            let _e278 = phi_6595_;
            let _e282 = global.member[_e68].member;
            let _e285 = fma(_e278.xyz, _e282.xyz, vec3<f32>(0f, 0f, 0f));
            let _e288 = fma(_e278.w, _e282.w, 0f);
            let _e291 = fma(2.0078433f, step(_e285.x, -0.50392157f), _e285.x);
            let _e297 = fma(2.0078433f, step(_e285.y, -0.50392157f), _e285.y);
            let _e303 = fma(2.0078433f, step(_e285.z, -0.50392157f), _e285.z);
            let _e308 = fma(2.0078433f, step(_e288, -0.50392157f), _e288);
            let _e311 = clamp(fma(-2.0078433f, step(1.5039216f, _e308), _e308), 0f, 1f);
            let _e316 = global.member[_e68].member_5[3i];
            if (_e311 < _e316) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e318 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e291), _e291), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e297), _e297), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), _e311);
            let _e323 = vec4<f32>(_e318.x, _e318.y, _e318.z, _e311);
            let _e327 = global_3.member[_e60].member_4;
            phi_11533_ = _e323;
            if (_e327 > 0u) {
                let _e348 = (f32(((_e327 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e323, vec4<f32>((f32(((_e327 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e327 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e327 >> u32(8u)) & 255u)) * 0.003921569f), _e348), vec4(_e348));
            }
            let _e353 = phi_11533_;
            phi_11534_ = _e353;
            phi_11535_ = true;
            break;
        }
    }
    let _e355 = phi_11534_;
    let _e357 = phi_11535_;
    if !(_e357) {
        discard;
    }
    global_10 = _e355;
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
