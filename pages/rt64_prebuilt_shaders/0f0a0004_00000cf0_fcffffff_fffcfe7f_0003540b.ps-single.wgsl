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

struct type_23 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

@group(0) @binding(3)
var<storage> global: type_10;
@group(0) @binding(4)
var<storage> global_1: type_16;
@group(0) @binding(5)
var<storage> global_2: type_20;
@group(1) @binding(0)
var global_3: texture_2d<f32>;
@group(3) @binding(0)
var<uniform> global_4: type_23;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;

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

    let _e62 = global_5;
    let _e63 = global_6;
    let _e64 = global_8;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e63);
            let _e68 = dpdy(_e63);
            if (_e62.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e73 = global_4.member_1;
            let _e74 = _e73.yy;
            let _e76 = global_4.member_2;
            let _e77 = vec2<f32>(_e76, 0f);
            let _e78 = (floor(_e62.xy) + _e77);
            let _e82 = fma(-(floor((_e78 / _e74))), _e74, _e78);
            let _e87 = (select(_e82, (_e82 - _e74), (_e82 > (_e74 - vec2<f32>(0.015625f, 0.015625f)))) - _e77);
            let _e96 = vec2<f32>(_e67.x, _e68.y);
            let _e105 = global_2.member[_e64].member_5;
            let _e109 = global_2.member[_e64].member_6;
            let _e113 = global_2.member[_e64].member_7;
            let _e117 = global_2.member[_e64].member_8;
            let _e118 = vec2<f32>(_e113, _e117);
            phi_672_ = fma(-((vec2<f32>((_e87.x + _e76), _e87.y) % _e74)), _e96, _e63);
            if any((_e118 != vec2<f32>(0f, 0f))) {
                let _e121 = vec2<f32>(_e105, _e109);
                phi_672_ = fma(floor((((_e63 + ((_e67 + _e68) * 0.5f)) - _e121) / (_e118 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e118 == vec2<f32>(0f, 0f)))))), _e118, _e121);
            }
            let _e133 = phi_672_;
            let _e137 = global_2.member[_e64].member_2;
            let _e141 = global.member[_e137].member_5;
            let _e145 = global.member[_e137].member_6;
            let _e149 = global.member[_e137].member_7;
            let _e153 = global.member[_e137].member_8;
            let _e157 = global.member[_e137].member_9;
            let _e161 = global.member[_e137].member_10;
            let _e165 = global.member[_e137].member_11;
            let _e169 = global.member[_e137].member_12;
            let _e170 = global_2.member[_e64].member_2;
            let _e174 = global_1.member[_e170].member;
            let _e178 = global_1.member[_e170].member_1;
            let _e182 = global_1.member[_e170].member_2;
            let _e186 = global_1.member[_e170].member_3;
            let _e190 = global_1.member[_e170].member_4;
            let _e194 = global_1.member[_e170].member_6;
            let _e196 = ((_e194 & 2u) != 0u);
            let _e201 = ((select(_e133, fma(-(min(_e96, vec2<f32>(0f, 0f))), _e74, _e63), vec2(_e196)) * 1f) * vec2<f32>(_e149, _e153));
            phi_3800_ = _e201;
            if !(_e196) {
                phi_3800_ = (round((_e201 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e207 = phi_3800_;
            phi_3806_ = _e207;
            if ((_e194 & 32u) != 0u) {
                phi_3806_ = (_e207 + vec2<f32>(0.5f, 0.5f));
            }
            let _e212 = phi_3806_;
            let _e216 = fma(_e212, _e178, ((vec2<f32>(_e157, _e161) * _e174) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e216;
            if _e196 {
                phi_3833_ = (round((_e216 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e221 = phi_3833_;
            let _e223 = ((_e194 & 16u) != 0u);
            if _e223 {
                let _e224 = (_e67 * _e178);
                let _e225 = (_e68 * _e178);
                let _e230 = fma(0.5f, log2(max(dot(_e224, _e224), dot(_e225, _e225))), -0.25f);
                let _e232 = (_e190.z - 1f);
                let _e233 = floor(_e230);
                phi_3911_ = u32(min(_e233, _e232));
                phi_3912_ = u32(min((_e233 + 1f), _e232));
                phi_3913_ = _e230;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e240 = phi_3911_;
            let _e242 = phi_3912_;
            let _e244 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e247 = phi_3923_;
                let _e249 = phi_3925_;
                let _e251 = phi_3927_;
                local = _e249;
                local_1 = _e247;
                local_4 = _e249;
                if (_e251 < select(1u, 2u, _e223)) {
                    let _e253 = (_e251 == 0u);
                    let _e254 = select(_e242, _e240, _e253);
                    let _e259 = vec2(f32((1u << u32((_e254 & 31u)))));
                    let _e261 = (_e178 / _e259);
                    let _e263 = vec2<i32>(floor((_e221 / _e259)));
                    let _e277 = i32(clamp(f32(_e263.x), 0f, (fma(round((_e261.x * _e165)), 0.25f, (round((_e261.x * _e157)) * -0.25f)) + round((_e261.x - 1f)))));
                    let _e291 = i32(clamp(f32(_e263.y), 0f, (fma(round((_e261.y * _e169)), 0.25f, (round((_e261.y * _e161)) * -0.25f)) + round((_e261.y - 1f)))));
                    let _e295 = i32(round((f32(_e141) * _e261.x)));
                    switch i32(0u) {
                        default: {
                            if (_e295 != 0i) {
                                phi_4046_ = (_e277 - (_e295 * i32(floor((f32(_e277) / f32(_e295))))));
                                break;
                            } else {
                                phi_4046_ = _e277;
                                break;
                            }
                        }
                    }
                    let _e306 = phi_4046_;
                    let _e310 = i32(round((f32(_e145) * _e261.y)));
                    switch i32(0u) {
                        default: {
                            if (_e310 != 0i) {
                                phi_4115_ = (_e291 - (_e310 * i32(floor((f32(_e291) / f32(_e310))))));
                                break;
                            } else {
                                phi_4115_ = _e291;
                                break;
                            }
                        }
                    }
                    let _e321 = phi_4115_;
                    let _e326 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e306, _e321)) & _e186) + _e182));
                    let _e327 = bitcast<i32>(_e254);
                    let _e332 = textureLoad(global_3, vec3<i32>(_e326.x, _e326.y, _e327).xy, _e327);
                    let _e333 = vec4(_e253);
                    local_2 = select(_e332, _e247, _e333);
                    local_3 = select(_e249, _e332, _e333);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e418 = local_2;
                    phi_3923_ = _e418;
                    let _e421 = local_3;
                    phi_3925_ = _e421;
                    phi_3927_ = (_e251 + 1u);
                }
            }
            if !(_e223) {
                let _e429 = local_4;
                phi_6579_ = _e429;
            } else {
                let _e341 = local;
                let _e343 = local_1;
                phi_6579_ = mix(_e341, _e343, vec4(fract(_e244)));
            }
            let _e346 = phi_6579_;
            let _e348 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e346.xyz);
            let _e351 = fma(2.0078433f, step(_e348.x, -0.50392157f), _e348.x);
            let _e357 = fma(2.0078433f, step(_e348.y, -0.50392157f), _e348.y);
            let _e363 = fma(2.0078433f, step(_e348.z, -0.50392157f), _e348.z);
            let _e367 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e351), _e351), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e357), _e357), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e363), _e363), 0f, 1f), 1f);
            let _e373 = vec4<f32>(_e367.x, _e367.y, _e367.z, min(0.03137255f, 0.02745098f));
            let _e377 = global_2.member[_e64].member_4;
            phi_11533_ = _e373;
            if (_e377 > 0u) {
                let _e398 = (f32(((_e377 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e373, vec4<f32>((f32(((_e377 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e377 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e377 >> u32(8u)) & 255u)) * 0.003921569f), _e398), vec4(_e398));
            }
            let _e403 = phi_11533_;
            phi_11534_ = _e403;
            phi_11535_ = true;
            break;
        }
    }
    let _e405 = phi_11534_;
    let _e407 = phi_11535_;
    if !(_e407) {
        discard;
    }
    global_9 = _e405;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e9 = global_9;
    return _e9;
}
