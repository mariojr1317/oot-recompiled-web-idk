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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e64 = global_6;
    let _e65 = global_7;
    let _e66 = global_9;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e65);
            let _e70 = dpdy(_e65);
            let _e74 = global_3.member[_e66].member;
            if (_e64.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e79 = global_5.member_1;
            let _e80 = _e79.yy;
            let _e82 = global_5.member_2;
            let _e83 = vec2<f32>(_e82, 0f);
            let _e84 = (floor(_e64.xy) + _e83);
            let _e88 = fma(-(floor((_e84 / _e80))), _e80, _e84);
            let _e93 = (select(_e88, (_e88 - _e80), (_e88 > (_e80 - vec2<f32>(0.015625f, 0.015625f)))) - _e83);
            let _e102 = vec2<f32>(_e69.x, _e70.y);
            let _e111 = global_3.member[_e66].member_5;
            let _e115 = global_3.member[_e66].member_6;
            let _e119 = global_3.member[_e66].member_7;
            let _e123 = global_3.member[_e66].member_8;
            let _e124 = vec2<f32>(_e119, _e123);
            phi_672_ = fma(-((vec2<f32>((_e93.x + _e82), _e93.y) % _e80)), _e102, _e65);
            if any((_e124 != vec2<f32>(0f, 0f))) {
                let _e127 = vec2<f32>(_e111, _e115);
                phi_672_ = fma(floor((((_e65 + ((_e69 + _e70) * 0.5f)) - _e127) / (_e124 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e124 == vec2<f32>(0f, 0f)))))), _e124, _e127);
            }
            let _e139 = phi_672_;
            let _e143 = global_3.member[_e66].member_2;
            let _e147 = global_1.member[_e143].member_5;
            let _e151 = global_1.member[_e143].member_6;
            let _e155 = global_1.member[_e143].member_7;
            let _e159 = global_1.member[_e143].member_8;
            let _e163 = global_1.member[_e143].member_9;
            let _e167 = global_1.member[_e143].member_10;
            let _e171 = global_1.member[_e143].member_11;
            let _e175 = global_1.member[_e143].member_12;
            let _e176 = global_3.member[_e66].member_2;
            let _e180 = global_2.member[_e176].member;
            let _e184 = global_2.member[_e176].member_1;
            let _e188 = global_2.member[_e176].member_2;
            let _e192 = global_2.member[_e176].member_3;
            let _e196 = global_2.member[_e176].member_4;
            let _e200 = global_2.member[_e176].member_6;
            let _e202 = ((_e200 & 2u) != 0u);
            let _e207 = ((select(_e139, fma(-(min(_e102, vec2<f32>(0f, 0f))), _e80, _e65), vec2(_e202)) * 1f) * vec2<f32>(_e155, _e159));
            phi_3800_ = _e207;
            if !(_e202) {
                phi_3800_ = (round((_e207 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e213 = phi_3800_;
            phi_3806_ = _e213;
            if ((_e200 & 32u) != 0u) {
                phi_3806_ = (_e213 + vec2<f32>(0.5f, 0.5f));
            }
            let _e218 = phi_3806_;
            let _e222 = fma(_e218, _e184, ((vec2<f32>(_e163, _e167) * _e180) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e222;
            if _e202 {
                phi_3833_ = (round((_e222 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e227 = phi_3833_;
            let _e229 = ((_e200 & 16u) != 0u);
            if _e229 {
                let _e230 = (_e69 * _e184);
                let _e231 = (_e70 * _e184);
                let _e236 = fma(0.5f, log2(max(dot(_e230, _e230), dot(_e231, _e231))), -0.25f);
                let _e238 = (_e196.z - 1f);
                let _e239 = floor(_e236);
                phi_3911_ = u32(min(_e239, _e238));
                phi_3912_ = u32(min((_e239 + 1f), _e238));
                phi_3913_ = _e236;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e246 = phi_3911_;
            let _e248 = phi_3912_;
            let _e250 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e253 = phi_3923_;
                let _e255 = phi_3925_;
                let _e257 = phi_3927_;
                local = _e255;
                local_1 = _e253;
                local_4 = _e255;
                if (_e257 < select(1u, 2u, _e229)) {
                    let _e259 = (_e257 == 0u);
                    let _e260 = select(_e248, _e246, _e259);
                    let _e265 = vec2(f32((1u << u32((_e260 & 31u)))));
                    let _e267 = (_e184 / _e265);
                    let _e269 = vec2<i32>(floor((_e227 / _e265)));
                    let _e283 = i32(clamp(f32(_e269.x), 0f, (fma(round((_e267.x * _e171)), 0.25f, (round((_e267.x * _e163)) * -0.25f)) + round((_e267.x - 1f)))));
                    let _e297 = i32(clamp(f32(_e269.y), 0f, (fma(round((_e267.y * _e175)), 0.25f, (round((_e267.y * _e167)) * -0.25f)) + round((_e267.y - 1f)))));
                    let _e301 = i32(round((f32(_e147) * _e267.x)));
                    switch i32(0u) {
                        default: {
                            if (_e301 != 0i) {
                                phi_4046_ = (_e283 - (_e301 * i32(floor((f32(_e283) / f32(_e301))))));
                                break;
                            } else {
                                phi_4046_ = _e283;
                                break;
                            }
                        }
                    }
                    let _e312 = phi_4046_;
                    let _e316 = i32(round((f32(_e151) * _e267.y)));
                    switch i32(0u) {
                        default: {
                            if (_e316 != 0i) {
                                phi_4115_ = (_e297 - (_e316 * i32(floor((f32(_e297) / f32(_e316))))));
                                break;
                            } else {
                                phi_4115_ = _e297;
                                break;
                            }
                        }
                    }
                    let _e327 = phi_4115_;
                    let _e332 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e312, _e327)) & _e192) + _e188));
                    let _e333 = bitcast<i32>(_e260);
                    let _e338 = textureLoad(global_4, vec3<i32>(_e332.x, _e332.y, _e333).xy, _e333);
                    let _e339 = vec4(_e259);
                    local_2 = select(_e338, _e253, _e339);
                    local_3 = select(_e255, _e338, _e339);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e429 = local_2;
                    phi_3923_ = _e429;
                    let _e432 = local_3;
                    phi_3925_ = _e432;
                    phi_3927_ = (_e257 + 1u);
                }
            }
            if !(_e229) {
                let _e440 = local_4;
                phi_6579_ = _e440;
            } else {
                let _e347 = local;
                let _e349 = local_1;
                phi_6579_ = mix(_e347, _e349, vec4(fract(_e250)));
            }
            let _e352 = phi_6579_;
            let _e356 = global.member[_e74].member_3;
            let _e359 = fma(_e352.xyz, _e356.xyz, vec3<f32>(0f, 0f, 0f));
            let _e362 = fma(2.0078433f, step(_e359.x, -0.50392157f), _e359.x);
            let _e368 = fma(2.0078433f, step(_e359.y, -0.50392157f), _e359.y);
            let _e374 = fma(2.0078433f, step(_e359.z, -0.50392157f), _e359.z);
            let _e378 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e362), _e362), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e368), _e368), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e374), _e374), 0f, 1f), 1f);
            let _e384 = vec4<f32>(_e378.x, _e378.y, _e378.z, min(0.03137255f, 0.02745098f));
            let _e388 = global_3.member[_e66].member_4;
            phi_11533_ = _e384;
            if (_e388 > 0u) {
                let _e409 = (f32(((_e388 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e384, vec4<f32>((f32(((_e388 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e388 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e388 >> u32(8u)) & 255u)) * 0.003921569f), _e409), vec4(_e409));
            }
            let _e414 = phi_11533_;
            phi_11534_ = _e414;
            phi_11535_ = true;
            break;
        }
    }
    let _e416 = phi_11534_;
    let _e418 = phi_11535_;
    if !(_e418) {
        discard;
    }
    global_10 = _e416;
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
