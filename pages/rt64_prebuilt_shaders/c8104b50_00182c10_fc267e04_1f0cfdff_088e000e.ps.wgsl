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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;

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
    var local_2: vec2<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e59 = global_8;
    let _e60 = global_9;
    let _e61 = global_10;
    let _e62 = global_11;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e60);
            let _e66 = dpdy(_e60);
            let _e70 = global_3.member[_e62].member;
            if (_e59.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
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
                    let _e112 = (_e60 * 1f);
                    let _e114 = (_e112 * vec2<f32>(_e79, _e83));
                    phi_3800_ = _e114;
                    local_2 = _e112;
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
                        let _e137 = textureSampleGrad(global_4, global_6, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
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
                        local_5 = _e142;
                        if (_e144 < select(1u, 2u, _e131)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e148 = vec2<i32>(floor(_e129));
                            let _e150 = vec2<i32>(_e104.xy);
                            let _e151 = (vec2<i32>(1i, 1i) * _e150);
                            let _e154 = (((_e148 % _e151) + _e151) % _e151);
                            let _e156 = (_e151 - vec2<i32>(1i, 1i));
                            let _e158 = select((_e156 - _e154), _e154, (_e154 < _e150));
                            let _e162 = ((((_e148 + vec2<i32>(0i, 1i)) % _e151) + _e151) % _e151);
                            let _e165 = select((_e156 - _e162), _e162, (_e162 < _e150));
                            let _e169 = ((((_e148 + vec2<i32>(1i, 0i)) % _e151) + _e151) % _e151);
                            let _e172 = select((_e156 - _e169), _e169, (_e169 < _e150));
                            let _e176 = ((((_e148 + vec2<i32>(1i, 1i)) % _e151) + _e151) % _e151);
                            let _e179 = select((_e156 - _e176), _e176, (_e176 < _e150));
                            let _e184 = textureLoad(global_4, vec3<i32>(_e158.x, _e158.y, 0i).xy, 0i);
                            let _e189 = textureLoad(global_4, vec3<i32>(_e165.x, _e165.y, 0i).xy, 0i);
                            let _e194 = textureLoad(global_4, vec3<i32>(_e172.x, _e172.y, 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(_e179.x, _e179.y, 0i).xy, 0i);
                            let _e201 = (_e129 - vec2<f32>(_e148));
                            let _e219 = mix((mix(_e184, _e194, vec4(_e201.x)) + ((_e189 - _e184) * _e201.y)), (mix(_e199, _e189, vec4((1f - _e201.x))) + ((_e194 - _e199) * (1f - _e201.y))), vec4(step(1f, (_e201.x + _e201.y))));
                            let _e220 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e219, _e140, _e220);
                            phi_3925_ = select(_e142, _e219, _e220);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e539 = local_5;
                        phi_6579_ = _e539;
                    } else {
                        let _e228 = local;
                        let _e230 = local_1;
                        phi_6579_ = mix(_e228, _e230, vec4(fract(f32())));
                    }
                    let _e233 = phi_6579_;
                    phi_6595_ = _e233;
                    break;
                }
            }
            let _e235 = phi_6595_;
            let _e236 = global_3.member[_e62].member_2;
            let _e237 = (_e236 + 1u);
            let _e241 = global_1.member[_e237].member_7;
            let _e245 = global_1.member[_e237].member_8;
            let _e249 = global_1.member[_e237].member_9;
            let _e253 = global_1.member[_e237].member_10;
            let _e254 = global_3.member[_e62].member_2;
            let _e255 = (_e254 + 1u);
            let _e259 = global_2.member[_e255].member;
            let _e263 = global_2.member[_e255].member_1;
            let _e267 = global_2.member[_e255].member_4;
            let _e271 = global_2.member[_e255].member_6;
            switch i32(0u) {
                default: {
                    let _e277 = local_2;
                    let _e278 = (_e277 * vec2<f32>(_e241, _e245));
                    phi_6695_ = _e278;
                    if !(((_e271 & 2u) != 0u)) {
                        phi_6695_ = (round((_e278 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e284 = phi_6695_;
                    phi_6708_ = _e284;
                    if ((_e271 & 32u) != 0u) {
                        phi_6708_ = (_e284 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e289 = phi_6708_;
                    let _e293 = fma(_e289, _e263, ((vec2<f32>(_e249, _e253) * _e259) * vec2<f32>(-0.25f, -0.25f)));
                    let _e295 = ((_e271 & 16u) != 0u);
                    if _e295 {
                        let _e296 = _e267.xy;
                        let _e298 = (_e296 / _e263);
                        let _e301 = textureSampleGrad(global_5, global_7, (_e293 / _e296), (_e65 / _e298), (_e66 / _e298));
                        phi_9496_ = _e301;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e304 = phi_6824_;
                        let _e306 = phi_6826_;
                        let _e308 = phi_6828_;
                        local_3 = _e306;
                        local_4 = _e304;
                        local_6 = _e306;
                        if (_e308 < select(1u, 2u, _e295)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e312 = vec2<i32>(floor(_e293));
                            let _e314 = vec2<i32>(_e267.xy);
                            let _e315 = (vec2<i32>(1i, 1i) * _e314);
                            let _e318 = (((_e312 % _e315) + _e315) % _e315);
                            let _e320 = (_e315 - vec2<i32>(1i, 1i));
                            let _e322 = select((_e320 - _e318), _e318, (_e318 < _e314));
                            let _e326 = ((((_e312 + vec2<i32>(0i, 1i)) % _e315) + _e315) % _e315);
                            let _e329 = select((_e320 - _e326), _e326, (_e326 < _e314));
                            let _e333 = ((((_e312 + vec2<i32>(1i, 0i)) % _e315) + _e315) % _e315);
                            let _e336 = select((_e320 - _e333), _e333, (_e333 < _e314));
                            let _e340 = ((((_e312 + vec2<i32>(1i, 1i)) % _e315) + _e315) % _e315);
                            let _e343 = select((_e320 - _e340), _e340, (_e340 < _e314));
                            let _e348 = textureLoad(global_5, vec3<i32>(_e322.x, _e322.y, 0i).xy, 0i);
                            let _e353 = textureLoad(global_5, vec3<i32>(_e329.x, _e329.y, 0i).xy, 0i);
                            let _e358 = textureLoad(global_5, vec3<i32>(_e336.x, _e336.y, 0i).xy, 0i);
                            let _e363 = textureLoad(global_5, vec3<i32>(_e343.x, _e343.y, 0i).xy, 0i);
                            let _e365 = (_e293 - vec2<f32>(_e312));
                            let _e383 = mix((mix(_e348, _e358, vec4(_e365.x)) + ((_e353 - _e348) * _e365.y)), (mix(_e363, _e353, vec4((1f - _e365.x))) + ((_e358 - _e363) * (1f - _e365.y))), vec4(step(1f, (_e365.x + _e365.y))));
                            let _e384 = vec4((_e308 == 0u));
                            phi_6824_ = select(_e383, _e304, _e384);
                            phi_6826_ = select(_e306, _e383, _e384);
                            phi_6828_ = (_e308 + 1u);
                        }
                    }
                    if !(_e295) {
                        let _e551 = local_6;
                        phi_9480_ = _e551;
                    } else {
                        let _e392 = local_3;
                        let _e394 = local_4;
                        phi_9480_ = mix(_e392, _e394, vec4(fract(f32())));
                    }
                    let _e397 = phi_9480_;
                    phi_9496_ = _e397;
                    break;
                }
            }
            let _e399 = phi_9496_;
            let _e403 = global.member[_e70].member;
            let _e407 = global.member[_e70].member_3;
            let _e409 = _e235.xyz;
            let _e413 = fma((_e399.xyz - _e409), vec3(_e407.w), _e409);
            let _e414 = fma(0f, 0f, 1f);
            let _e416 = fma(2.0078433f, step(_e414, -0.50392157f), _e414);
            let _e418 = fma(-2.0078433f, step(1.5039216f, _e416), _e416);
            let _e421 = fma(2.0078433f, step(_e413.x, -0.50392157f), _e413.x);
            let _e426 = fma(2.0078433f, step(_e413.y, -0.50392157f), _e413.y);
            let _e431 = fma(2.0078433f, step(_e413.z, -0.50392157f), _e413.z);
            let _e437 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e421), _e421), fma(-2.0078433f, step(1.5039216f, _e426), _e426), fma(-2.0078433f, step(1.5039216f, _e431), _e431), _e418).xyz, _e61.xyz, vec3<f32>(0f, 0f, 0f));
            let _e439 = fma(_e418, _e403.w, 0f);
            let _e442 = fma(2.0078433f, step(_e437.x, -0.50392157f), _e437.x);
            let _e448 = fma(2.0078433f, step(_e437.y, -0.50392157f), _e437.y);
            let _e454 = fma(2.0078433f, step(_e437.z, -0.50392157f), _e437.z);
            let _e459 = fma(2.0078433f, step(_e439, -0.50392157f), _e439);
            let _e463 = clamp(fma(-2.0078433f, step(1.5039216f, _e459), _e459), 0f, 1f);
            let _e467 = global.member[_e70].member_4;
            let _e478 = ((((_e467.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e442), _e442), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e448), _e448), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e454), _e454), 0f, 1f), _e459).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e482 = vec4<f32>(_e478.x, _e478.y, _e478.z, _e463);
            let _e492 = vec4<f32>(_e482.x, _e482.y, _e482.z, 0f);
            let _e496 = global_3.member[_e62].member_4;
            phi_11528_ = _e492;
            if (_e496 > 0u) {
                let _e517 = (f32(((_e496 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e492, vec4<f32>((f32(((_e496 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e496 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e496 >> u32(8u)) & 255u)) * 0.003921569f), _e517), vec4(_e517));
            }
            let _e522 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e463);
            phi_11530_ = _e522;
            phi_11531_ = true;
            break;
        }
    }
    let _e524 = phi_11529_;
    let _e526 = phi_11530_;
    let _e528 = phi_11531_;
    if !(_e528) {
        discard;
    }
    global_12 = _e526;
    global_13 = _e524;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e10 = global_12;
    let _e11 = global_13;
    return FragmentOutput(_e10, _e11);
}
