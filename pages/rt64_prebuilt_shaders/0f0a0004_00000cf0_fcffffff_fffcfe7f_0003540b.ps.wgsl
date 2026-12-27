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

struct type_23 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_4: type_23;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;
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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e64 = global_5;
    let _e65 = global_6;
    let _e66 = global_8;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e65);
            let _e70 = dpdy(_e65);
            if (_e64.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e75 = global_4.member_1;
            let _e76 = _e75.yy;
            let _e78 = global_4.member_2;
            let _e79 = vec2<f32>(_e78, 0f);
            let _e80 = (floor(_e64.xy) + _e79);
            let _e84 = fma(-(floor((_e80 / _e76))), _e76, _e80);
            let _e89 = (select(_e84, (_e84 - _e76), (_e84 > (_e76 - vec2<f32>(0.015625f, 0.015625f)))) - _e79);
            let _e98 = vec2<f32>(_e69.x, _e70.y);
            let _e107 = global_2.member[_e66].member_5;
            let _e111 = global_2.member[_e66].member_6;
            let _e115 = global_2.member[_e66].member_7;
            let _e119 = global_2.member[_e66].member_8;
            let _e120 = vec2<f32>(_e115, _e119);
            phi_672_ = fma(-((vec2<f32>((_e89.x + _e78), _e89.y) % _e76)), _e98, _e65);
            if any((_e120 != vec2<f32>(0f, 0f))) {
                let _e123 = vec2<f32>(_e107, _e111);
                phi_672_ = fma(floor((((_e65 + ((_e69 + _e70) * 0.5f)) - _e123) / (_e120 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e120 == vec2<f32>(0f, 0f)))))), _e120, _e123);
            }
            let _e135 = phi_672_;
            let _e139 = global_2.member[_e66].member_2;
            let _e143 = global.member[_e139].member_5;
            let _e147 = global.member[_e139].member_6;
            let _e151 = global.member[_e139].member_7;
            let _e155 = global.member[_e139].member_8;
            let _e159 = global.member[_e139].member_9;
            let _e163 = global.member[_e139].member_10;
            let _e167 = global.member[_e139].member_11;
            let _e171 = global.member[_e139].member_12;
            let _e172 = global_2.member[_e66].member_2;
            let _e176 = global_1.member[_e172].member;
            let _e180 = global_1.member[_e172].member_1;
            let _e184 = global_1.member[_e172].member_2;
            let _e188 = global_1.member[_e172].member_3;
            let _e192 = global_1.member[_e172].member_4;
            let _e196 = global_1.member[_e172].member_6;
            let _e198 = ((_e196 & 2u) != 0u);
            let _e203 = ((select(_e135, fma(-(min(_e98, vec2<f32>(0f, 0f))), _e76, _e65), vec2(_e198)) * 1f) * vec2<f32>(_e151, _e155));
            phi_3800_ = _e203;
            if !(_e198) {
                phi_3800_ = (round((_e203 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e209 = phi_3800_;
            phi_3806_ = _e209;
            if ((_e196 & 32u) != 0u) {
                phi_3806_ = (_e209 + vec2<f32>(0.5f, 0.5f));
            }
            let _e214 = phi_3806_;
            let _e218 = fma(_e214, _e180, ((vec2<f32>(_e159, _e163) * _e176) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e218;
            if _e198 {
                phi_3833_ = (round((_e218 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e223 = phi_3833_;
            let _e225 = ((_e196 & 16u) != 0u);
            if _e225 {
                let _e226 = (_e69 * _e180);
                let _e227 = (_e70 * _e180);
                let _e232 = fma(0.5f, log2(max(dot(_e226, _e226), dot(_e227, _e227))), -0.25f);
                let _e234 = (_e192.z - 1f);
                let _e235 = floor(_e232);
                phi_3911_ = u32(min(_e235, _e234));
                phi_3912_ = u32(min((_e235 + 1f), _e234));
                phi_3913_ = _e232;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e242 = phi_3911_;
            let _e244 = phi_3912_;
            let _e246 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e249 = phi_3923_;
                let _e251 = phi_3925_;
                let _e253 = phi_3927_;
                local = _e251;
                local_1 = _e249;
                local_4 = _e251;
                if (_e253 < select(1u, 2u, _e225)) {
                    let _e255 = (_e253 == 0u);
                    let _e256 = select(_e244, _e242, _e255);
                    let _e261 = vec2(f32((1u << u32((_e256 & 31u)))));
                    let _e263 = (_e180 / _e261);
                    let _e265 = vec2<i32>(floor((_e223 / _e261)));
                    let _e279 = i32(clamp(f32(_e265.x), 0f, (fma(round((_e263.x * _e167)), 0.25f, (round((_e263.x * _e159)) * -0.25f)) + round((_e263.x - 1f)))));
                    let _e293 = i32(clamp(f32(_e265.y), 0f, (fma(round((_e263.y * _e171)), 0.25f, (round((_e263.y * _e163)) * -0.25f)) + round((_e263.y - 1f)))));
                    let _e297 = i32(round((f32(_e143) * _e263.x)));
                    switch i32(0u) {
                        default: {
                            if (_e297 != 0i) {
                                phi_4046_ = (_e279 - (_e297 * i32(floor((f32(_e279) / f32(_e297))))));
                                break;
                            } else {
                                phi_4046_ = _e279;
                                break;
                            }
                        }
                    }
                    let _e308 = phi_4046_;
                    let _e312 = i32(round((f32(_e147) * _e263.y)));
                    switch i32(0u) {
                        default: {
                            if (_e312 != 0i) {
                                phi_4115_ = (_e293 - (_e312 * i32(floor((f32(_e293) / f32(_e312))))));
                                break;
                            } else {
                                phi_4115_ = _e293;
                                break;
                            }
                        }
                    }
                    let _e323 = phi_4115_;
                    let _e328 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e308, _e323)) & _e188) + _e184));
                    let _e329 = bitcast<i32>(_e256);
                    let _e334 = textureLoad(global_3, vec3<i32>(_e328.x, _e328.y, _e329).xy, _e329);
                    let _e335 = vec4(_e255);
                    local_2 = select(_e334, _e249, _e335);
                    local_3 = select(_e251, _e334, _e335);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e422 = local_2;
                    phi_3923_ = _e422;
                    let _e425 = local_3;
                    phi_3925_ = _e425;
                    phi_3927_ = (_e253 + 1u);
                }
            }
            if !(_e225) {
                let _e433 = local_4;
                phi_6579_ = _e433;
            } else {
                let _e343 = local;
                let _e345 = local_1;
                phi_6579_ = mix(_e343, _e345, vec4(fract(_e246)));
            }
            let _e348 = phi_6579_;
            let _e350 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e348.xyz);
            let _e353 = fma(2.0078433f, step(_e350.x, -0.50392157f), _e350.x);
            let _e359 = fma(2.0078433f, step(_e350.y, -0.50392157f), _e350.y);
            let _e365 = fma(2.0078433f, step(_e350.z, -0.50392157f), _e350.z);
            let _e369 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e353), _e353), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e359), _e359), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e365), _e365), 0f, 1f), 1f);
            let _e375 = vec4<f32>(_e369.x, _e369.y, _e369.z, min(0.03137255f, 0.02745098f));
            let _e379 = global_2.member[_e66].member_4;
            phi_11528_ = _e375;
            if (_e379 > 0u) {
                let _e400 = (f32(((_e379 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e375, vec4<f32>((f32(((_e379 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e379 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e379 >> u32(8u)) & 255u)) * 0.003921569f), _e400), vec4(_e400));
            }
            let _e405 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e405;
            phi_11531_ = true;
            break;
        }
    }
    let _e407 = phi_11529_;
    let _e409 = phi_11530_;
    let _e411 = phi_11531_;
    if !(_e411) {
        discard;
    }
    global_9 = _e409;
    global_10 = _e407;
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
