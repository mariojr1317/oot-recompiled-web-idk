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

    let _e62 = global_8;
    let _e63 = global_9;
    let _e64 = global_10;
    let _e65 = global_11;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e78 = global_3.member[_e65].member_2;
            let _e82 = global_1.member[_e78].member_7;
            let _e86 = global_1.member[_e78].member_8;
            let _e90 = global_1.member[_e78].member_9;
            let _e94 = global_1.member[_e78].member_10;
            let _e95 = global_3.member[_e65].member_2;
            let _e99 = global_2.member[_e95].member;
            let _e103 = global_2.member[_e95].member_1;
            let _e107 = global_2.member[_e95].member_4;
            let _e111 = global_2.member[_e95].member_6;
            switch i32(0u) {
                default: {
                    let _e115 = (_e63 * 1f);
                    let _e117 = (_e115 * vec2<f32>(_e82, _e86));
                    phi_3800_ = _e117;
                    local_2 = _e115;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3800_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3800_;
                    phi_3806_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3806_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3806_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_6, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6595_ = _e140;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e143 = phi_3923_;
                        let _e145 = phi_3925_;
                        let _e147 = phi_3927_;
                        local = _e145;
                        local_1 = _e143;
                        local_5 = _e145;
                        if (_e147 < select(1u, 2u, _e134)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e151 = vec2<i32>(floor(_e132));
                            let _e153 = vec2<i32>(_e107.xy);
                            let _e154 = (vec2<i32>(1i, 1i) * _e153);
                            let _e157 = (((_e151 % _e154) + _e154) % _e154);
                            let _e159 = (_e154 - vec2<i32>(1i, 1i));
                            let _e161 = select((_e159 - _e157), _e157, (_e157 < _e153));
                            let _e165 = ((((_e151 + vec2<i32>(0i, 1i)) % _e154) + _e154) % _e154);
                            let _e168 = select((_e159 - _e165), _e165, (_e165 < _e153));
                            let _e172 = ((((_e151 + vec2<i32>(1i, 0i)) % _e154) + _e154) % _e154);
                            let _e175 = select((_e159 - _e172), _e172, (_e172 < _e153));
                            let _e179 = ((((_e151 + vec2<i32>(1i, 1i)) % _e154) + _e154) % _e154);
                            let _e182 = select((_e159 - _e179), _e179, (_e179 < _e153));
                            let _e187 = textureLoad(global_4, vec3<i32>(_e161.x, _e161.y, 0i).xy, 0i);
                            let _e192 = textureLoad(global_4, vec3<i32>(_e168.x, _e168.y, 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(_e175.x, _e175.y, 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(_e182.x, _e182.y, 0i).xy, 0i);
                            let _e204 = (_e132 - vec2<f32>(_e151));
                            let _e222 = mix((mix(_e187, _e197, vec4(_e204.x)) + ((_e192 - _e187) * _e204.y)), (mix(_e202, _e192, vec4((1f - _e204.x))) + ((_e197 - _e202) * (1f - _e204.y))), vec4(step(1f, (_e204.x + _e204.y))));
                            let _e223 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e222, _e143, _e223);
                            phi_3925_ = select(_e145, _e222, _e223);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e548 = local_5;
                        phi_6579_ = _e548;
                    } else {
                        let _e231 = local;
                        let _e233 = local_1;
                        phi_6579_ = mix(_e231, _e233, vec4(fract(f32())));
                    }
                    let _e236 = phi_6579_;
                    phi_6594_ = _e236;
                    if ((_e111 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e236.x, _e236.y, _e236.z, select(0f, 1f, ((i32((round((_e236.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e253 = phi_6594_;
                    phi_6595_ = _e253;
                    break;
                }
            }
            let _e255 = phi_6595_;
            let _e256 = global_3.member[_e65].member_2;
            let _e257 = (_e256 + 1u);
            let _e261 = global_1.member[_e257].member_7;
            let _e265 = global_1.member[_e257].member_8;
            let _e269 = global_1.member[_e257].member_9;
            let _e273 = global_1.member[_e257].member_10;
            let _e274 = global_3.member[_e65].member_2;
            let _e275 = (_e274 + 1u);
            let _e279 = global_2.member[_e275].member;
            let _e283 = global_2.member[_e275].member_1;
            let _e287 = global_2.member[_e275].member_4;
            let _e291 = global_2.member[_e275].member_6;
            switch i32(0u) {
                default: {
                    let _e297 = local_2;
                    let _e298 = (_e297 * vec2<f32>(_e261, _e265));
                    phi_6695_ = _e298;
                    if !(((_e291 & 2u) != 0u)) {
                        phi_6695_ = (round((_e298 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e304 = phi_6695_;
                    phi_6708_ = _e304;
                    if ((_e291 & 32u) != 0u) {
                        phi_6708_ = (_e304 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e309 = phi_6708_;
                    let _e313 = fma(_e309, _e283, ((vec2<f32>(_e269, _e273) * _e279) * vec2<f32>(-0.25f, -0.25f)));
                    let _e315 = ((_e291 & 16u) != 0u);
                    if _e315 {
                        let _e316 = _e287.xy;
                        let _e318 = (_e316 / _e283);
                        let _e321 = textureSampleGrad(global_5, global_7, (_e313 / _e316), (_e68 / _e318), (_e69 / _e318));
                        phi_9496_ = _e321;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e324 = phi_6824_;
                        let _e326 = phi_6826_;
                        let _e328 = phi_6828_;
                        local_3 = _e326;
                        local_4 = _e324;
                        local_6 = _e326;
                        if (_e328 < select(1u, 2u, _e315)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e332 = vec2<i32>(floor(_e313));
                            let _e334 = vec2<i32>(_e287.xy);
                            let _e337 = (_e334.x - 1i);
                            let _e341 = (_e334.y - 1i);
                            let _e343 = (_e332 + vec2<i32>(0i, 1i));
                            let _e348 = (_e332 + vec2<i32>(1i, 0i));
                            let _e353 = (_e332 + vec2<i32>(1i, 1i));
                            let _e360 = textureLoad(global_5, vec3<i32>(clamp(_e332.x, 0i, _e337), clamp(_e332.y, 0i, _e341), 0i).xy, 0i);
                            let _e363 = textureLoad(global_5, vec3<i32>(clamp(_e343.x, 0i, _e337), clamp(_e343.y, 0i, _e341), 0i).xy, 0i);
                            let _e366 = textureLoad(global_5, vec3<i32>(clamp(_e348.x, 0i, _e337), clamp(_e348.y, 0i, _e341), 0i).xy, 0i);
                            let _e369 = textureLoad(global_5, vec3<i32>(clamp(_e353.x, 0i, _e337), clamp(_e353.y, 0i, _e341), 0i).xy, 0i);
                            let _e371 = (_e313 - vec2<f32>(_e332));
                            let _e389 = mix((mix(_e360, _e366, vec4(_e371.x)) + ((_e363 - _e360) * _e371.y)), (mix(_e369, _e363, vec4((1f - _e371.x))) + ((_e366 - _e369) * (1f - _e371.y))), vec4(step(1f, (_e371.x + _e371.y))));
                            let _e390 = vec4((_e328 == 0u));
                            phi_6824_ = select(_e389, _e324, _e390);
                            phi_6826_ = select(_e326, _e389, _e390);
                            phi_6828_ = (_e328 + 1u);
                        }
                    }
                    if !(_e315) {
                        let _e561 = local_6;
                        phi_9480_ = _e561;
                    } else {
                        let _e398 = local_3;
                        let _e400 = local_4;
                        phi_9480_ = mix(_e398, _e400, vec4(fract(f32())));
                    }
                    let _e403 = phi_9480_;
                    phi_9495_ = _e403;
                    if ((_e291 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e403.x, _e403.y, _e403.z, select(0f, 1f, ((i32((round((_e403.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e420 = phi_9495_;
                    phi_9496_ = _e420;
                    break;
                }
            }
            let _e422 = phi_9496_;
            let _e426 = global.member[_e73].member_3;
            let _e428 = _e255.xyz;
            let _e432 = fma((_e422.xyz - _e428), vec3(_e426.w), _e428);
            let _e436 = fma((_e422.w - _e255.w), _e426.w, _e255.w);
            let _e438 = fma(2.0078433f, step(_e436, -0.50392157f), _e436);
            let _e443 = fma(2.0078433f, step(_e432.x, -0.50392157f), _e432.x);
            let _e448 = fma(2.0078433f, step(_e432.y, -0.50392157f), _e432.y);
            let _e453 = fma(2.0078433f, step(_e432.z, -0.50392157f), _e432.z);
            let _e459 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e443), _e443), fma(-2.0078433f, step(1.5039216f, _e448), _e448), fma(-2.0078433f, step(1.5039216f, _e453), _e453), fma(-2.0078433f, step(1.5039216f, _e438), _e438)).xyz, _e64.xyz, vec3<f32>(0f, 0f, 0f));
            let _e462 = fma(2.0078433f, step(_e459.x, -0.50392157f), _e459.x);
            let _e468 = fma(2.0078433f, step(_e459.y, -0.50392157f), _e459.y);
            let _e474 = fma(2.0078433f, step(_e459.z, -0.50392157f), _e459.z);
            let _e482 = global.member[_e73].member_4;
            let _e493 = ((((_e482.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e462), _e462), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e468), _e468), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e474), _e474), 0f, 1f), f32()).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e497 = vec4<f32>(_e493.x, _e493.y, _e493.z, 1f);
            let _e503 = vec4<f32>(_e497.x, _e497.y, _e497.z, min(0.03137255f, 0.02745098f));
            let _e507 = global_3.member[_e65].member_4;
            phi_11533_ = _e503;
            if (_e507 > 0u) {
                let _e528 = (f32(((_e507 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e503, vec4<f32>((f32(((_e507 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(8u)) & 255u)) * 0.003921569f), _e528), vec4(_e528));
            }
            let _e533 = phi_11533_;
            phi_11534_ = _e533;
            phi_11535_ = true;
            break;
        }
    }
    let _e535 = phi_11534_;
    let _e537 = phi_11535_;
    if !(_e537) {
        discard;
    }
    global_12 = _e535;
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
