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
    var phi_6594_: vec4<f32>;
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
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_11;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 0.9980469f) {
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
                    let _e112 = (_e61 * 1f);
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
                        let _e563 = local_5;
                        phi_6579_ = _e563;
                    } else {
                        let _e228 = local;
                        let _e230 = local_1;
                        phi_6579_ = mix(_e228, _e230, vec4(fract(f32())));
                    }
                    let _e233 = phi_6579_;
                    phi_6594_ = _e233;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e233.x, _e233.y, _e233.z, select(0f, 1f, ((i32((round((_e233.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e250 = phi_6594_;
                    phi_6595_ = _e250;
                    break;
                }
            }
            let _e252 = phi_6595_;
            let _e253 = global_3.member[_e62].member_2;
            let _e254 = (_e253 + 1u);
            let _e258 = global_1.member[_e254].member_7;
            let _e262 = global_1.member[_e254].member_8;
            let _e266 = global_1.member[_e254].member_9;
            let _e270 = global_1.member[_e254].member_10;
            let _e271 = global_3.member[_e62].member_2;
            let _e272 = (_e271 + 1u);
            let _e276 = global_2.member[_e272].member;
            let _e280 = global_2.member[_e272].member_1;
            let _e284 = global_2.member[_e272].member_4;
            let _e288 = global_2.member[_e272].member_6;
            switch i32(0u) {
                default: {
                    let _e294 = local_2;
                    let _e295 = (_e294 * vec2<f32>(_e258, _e262));
                    phi_6695_ = _e295;
                    if !(((_e288 & 2u) != 0u)) {
                        phi_6695_ = (round((_e295 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e301 = phi_6695_;
                    phi_6708_ = _e301;
                    if ((_e288 & 32u) != 0u) {
                        phi_6708_ = (_e301 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e306 = phi_6708_;
                    let _e310 = fma(_e306, _e280, ((vec2<f32>(_e266, _e270) * _e276) * vec2<f32>(-0.25f, -0.25f)));
                    let _e312 = ((_e288 & 16u) != 0u);
                    if _e312 {
                        let _e313 = _e284.xy;
                        let _e315 = (_e313 / _e280);
                        let _e318 = textureSampleGrad(global_5, global_7, (_e310 / _e313), (_e65 / _e315), (_e66 / _e315));
                        phi_9496_ = _e318;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e321 = phi_6824_;
                        let _e323 = phi_6826_;
                        let _e325 = phi_6828_;
                        local_3 = _e323;
                        local_4 = _e321;
                        local_6 = _e323;
                        if (_e325 < select(1u, 2u, _e312)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e329 = vec2<i32>(floor(_e310));
                            let _e331 = vec2<i32>(_e284.xy);
                            let _e332 = (vec2<i32>(1i, 1i) * _e331);
                            let _e335 = (((_e329 % _e332) + _e332) % _e332);
                            let _e337 = (_e332 - vec2<i32>(1i, 1i));
                            let _e339 = select((_e337 - _e335), _e335, (_e335 < _e331));
                            let _e343 = ((((_e329 + vec2<i32>(0i, 1i)) % _e332) + _e332) % _e332);
                            let _e346 = select((_e337 - _e343), _e343, (_e343 < _e331));
                            let _e350 = ((((_e329 + vec2<i32>(1i, 0i)) % _e332) + _e332) % _e332);
                            let _e353 = select((_e337 - _e350), _e350, (_e350 < _e331));
                            let _e357 = ((((_e329 + vec2<i32>(1i, 1i)) % _e332) + _e332) % _e332);
                            let _e360 = select((_e337 - _e357), _e357, (_e357 < _e331));
                            let _e365 = textureLoad(global_5, vec3<i32>(_e339.x, _e339.y, 0i).xy, 0i);
                            let _e370 = textureLoad(global_5, vec3<i32>(_e346.x, _e346.y, 0i).xy, 0i);
                            let _e375 = textureLoad(global_5, vec3<i32>(_e353.x, _e353.y, 0i).xy, 0i);
                            let _e380 = textureLoad(global_5, vec3<i32>(_e360.x, _e360.y, 0i).xy, 0i);
                            let _e382 = (_e310 - vec2<f32>(_e329));
                            let _e400 = mix((mix(_e365, _e375, vec4(_e382.x)) + ((_e370 - _e365) * _e382.y)), (mix(_e380, _e370, vec4((1f - _e382.x))) + ((_e375 - _e380) * (1f - _e382.y))), vec4(step(1f, (_e382.x + _e382.y))));
                            let _e401 = vec4((_e325 == 0u));
                            phi_6824_ = select(_e400, _e321, _e401);
                            phi_6826_ = select(_e323, _e400, _e401);
                            phi_6828_ = (_e325 + 1u);
                        }
                    }
                    if !(_e312) {
                        let _e576 = local_6;
                        phi_9480_ = _e576;
                    } else {
                        let _e409 = local_3;
                        let _e411 = local_4;
                        phi_9480_ = mix(_e409, _e411, vec4(fract(f32())));
                    }
                    let _e414 = phi_9480_;
                    phi_9495_ = _e414;
                    if ((_e288 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e414.x, _e414.y, _e414.z, select(0f, 1f, ((i32((round((_e414.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e431 = phi_9495_;
                    phi_9496_ = _e431;
                    break;
                }
            }
            let _e433 = phi_9496_;
            let _e437 = global.member[_e70].member;
            let _e441 = global.member[_e70].member_3;
            let _e446 = global.member[_e70].member_1[0i];
            let _e448 = _e437.xyz;
            let _e452 = fma((_e433.xyz - _e448), vec3(_e446), _e252.xyz);
            let _e456 = fma((_e433.w - 1f), _e446, _e252.w);
            let _e458 = fma(2.0078433f, step(_e456, -0.50392157f), _e456);
            let _e460 = fma(-2.0078433f, step(1.5039216f, _e458), _e458);
            let _e463 = fma(2.0078433f, step(_e452.x, -1.0039216f), _e452.x);
            let _e468 = fma(2.0078433f, step(_e452.y, -1.0039216f), _e452.y);
            let _e473 = fma(2.0078433f, step(_e452.z, -1.0039216f), _e452.z);
            let _e477 = _e441.xyz;
            let _e480 = fma((_e448 - _e477), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e463), _e463), fma(-2.0078433f, step(1.0039216f, _e468), _e468), fma(-2.0078433f, step(1.0039216f, _e473), _e473), _e460).xyz, _e477);
            let _e482 = fma(_e460, _e441.w, 0f);
            let _e485 = fma(2.0078433f, step(_e480.x, -0.50392157f), _e480.x);
            let _e491 = fma(2.0078433f, step(_e480.y, -0.50392157f), _e480.y);
            let _e497 = fma(2.0078433f, step(_e480.z, -0.50392157f), _e480.z);
            let _e502 = fma(2.0078433f, step(_e482, -0.50392157f), _e482);
            let _e505 = clamp(fma(-2.0078433f, step(1.5039216f, _e502), _e502), 0f, 1f);
            let _e506 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e485), _e485), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f), _e505);
            let _e516 = vec4<f32>(_e506.x, _e506.y, _e506.z, 0f);
            let _e520 = global_3.member[_e62].member_4;
            phi_11528_ = _e516;
            if (_e520 > 0u) {
                let _e541 = (f32(((_e520 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e516, vec4<f32>((f32(((_e520 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e520 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e520 >> u32(8u)) & 255u)) * 0.003921569f), _e541), vec4(_e541));
            }
            let _e546 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e505);
            phi_11530_ = _e546;
            phi_11531_ = true;
            break;
        }
    }
    let _e548 = phi_11529_;
    let _e550 = phi_11530_;
    let _e552 = phi_11531_;
    if !(_e552) {
        discard;
    }
    global_12 = _e550;
    global_13 = _e548;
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
