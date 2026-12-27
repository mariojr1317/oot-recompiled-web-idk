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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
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
                        let _e569 = local_5;
                        phi_6579_ = _e569;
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
                        let _e582 = local_6;
                        phi_9480_ = _e582;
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
            let _e437 = global.member[_e70].member_3;
            let _e442 = global.member[_e70].member_1[0i];
            let _e444 = _e252.xyz;
            let _e448 = fma((_e433.xyz - _e444), vec3(_e437.w), _e444);
            let _e452 = fma((_e433.w - _e252.w), _e437.w, _e252.w);
            let _e454 = fma(2.0078433f, step(_e452, -0.50392157f), _e452);
            let _e456 = fma(-2.0078433f, step(1.5039216f, _e454), _e454);
            let _e459 = fma(2.0078433f, step(_e448.x, -0.50392157f), _e448.x);
            let _e464 = fma(2.0078433f, step(_e448.y, -0.50392157f), _e448.y);
            let _e469 = fma(2.0078433f, step(_e448.z, -0.50392157f), _e448.z);
            let _e475 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e459), _e459), fma(-2.0078433f, step(1.5039216f, _e464), _e464), fma(-2.0078433f, step(1.5039216f, _e469), _e469), _e456).xyz, _e61.xyz, vec3<f32>(0f, 0f, 0f));
            let _e476 = fma(_e252.w, _e442, _e456);
            let _e479 = fma(2.0078433f, step(_e475.x, -0.50392157f), _e475.x);
            let _e485 = fma(2.0078433f, step(_e475.y, -0.50392157f), _e475.y);
            let _e491 = fma(2.0078433f, step(_e475.z, -0.50392157f), _e475.z);
            let _e496 = fma(2.0078433f, step(_e476, -0.50392157f), _e476);
            let _e500 = clamp(fma(-2.0078433f, step(1.5039216f, _e496), _e496), 0f, 1f);
            let _e504 = global.member[_e70].member_4;
            let _e515 = ((((_e504.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e479), _e479), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e485), _e485), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e491), _e491), 0f, 1f), _e496).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e519 = vec4<f32>(_e515.x, _e515.y, _e515.z, _e500);
            let _e524 = vec4<f32>(_e519.x, _e519.y, _e519.z, _e500);
            let _e528 = global_3.member[_e62].member_4;
            phi_11533_ = _e524;
            if (_e528 > 0u) {
                let _e549 = (f32(((_e528 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e524, vec4<f32>((f32(((_e528 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e528 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e528 >> u32(8u)) & 255u)) * 0.003921569f), _e549), vec4(_e549));
            }
            let _e554 = phi_11533_;
            phi_11534_ = _e554;
            phi_11535_ = true;
            break;
        }
    }
    let _e556 = phi_11534_;
    let _e558 = phi_11535_;
    if !(_e558) {
        discard;
    }
    global_12 = _e556;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e9 = global_12;
    return _e9;
}
