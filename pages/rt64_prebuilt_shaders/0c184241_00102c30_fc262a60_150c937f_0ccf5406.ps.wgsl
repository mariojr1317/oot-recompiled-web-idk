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
var<private> global_11: vec4<f32>;
var<private> global_12: u32;
var<private> global_13: vec4<f32>;
var<private> global_14: vec4<f32>;

fn function_() {
    var phi_3805_: vec2<f32>;
    var phi_3811_: vec2<f32>;
    var phi_3928_: vec4<f32>;
    var phi_3930_: vec4<f32>;
    var phi_3932_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6584_: vec4<f32>;
    var phi_6599_: vec4<f32>;
    var phi_6600_: vec4<f32>;
    var local_2: vec2<f32>;
    var phi_6700_: vec2<f32>;
    var phi_6713_: vec2<f32>;
    var phi_6829_: vec4<f32>;
    var phi_6831_: vec4<f32>;
    var phi_6833_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9485_: vec4<f32>;
    var phi_9500_: vec4<f32>;
    var phi_9501_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: vec4<f32>;
    var phi_11536_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e63 = global_8;
    let _e64 = global_9;
    let _e65 = global_12;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e64);
            let _e69 = dpdy(_e64);
            let _e73 = global_3.member[_e65].member;
            if (_e63.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = vec4<f32>();
                phi_11536_ = false;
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
                    let _e115 = (_e64 * 0.5f);
                    let _e117 = (_e115 * vec2<f32>(_e82, _e86));
                    phi_3805_ = _e117;
                    local_2 = _e115;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3805_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3805_;
                    phi_3811_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3811_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3811_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_6, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6600_ = _e140;
                        break;
                    }
                    phi_3928_ = vec4<f32>();
                    phi_3930_ = vec4<f32>();
                    phi_3932_ = 0u;
                    loop {
                        let _e143 = phi_3928_;
                        let _e145 = phi_3930_;
                        let _e147 = phi_3932_;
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
                            let _e156 = (_e153.x - 1i);
                            let _e160 = (_e153.y - 1i);
                            let _e162 = (_e151 + vec2<i32>(0i, 1i));
                            let _e167 = (_e151 + vec2<i32>(1i, 0i));
                            let _e172 = (_e151 + vec2<i32>(1i, 1i));
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e151.x, 0i, _e156), clamp(_e151.y, 0i, _e160), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e162.x, 0i, _e156), clamp(_e162.y, 0i, _e160), 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e156), clamp(_e167.y, 0i, _e160), 0i).xy, 0i);
                            let _e188 = textureLoad(global_4, vec3<i32>(clamp(_e172.x, 0i, _e156), clamp(_e172.y, 0i, _e160), 0i).xy, 0i);
                            let _e190 = (_e132 - vec2<f32>(_e151));
                            let _e208 = mix((mix(_e179, _e185, vec4(_e190.x)) + ((_e182 - _e179) * _e190.y)), (mix(_e188, _e182, vec4((1f - _e190.x))) + ((_e185 - _e188) * (1f - _e190.y))), vec4(step(1f, (_e190.x + _e190.y))));
                            let _e209 = vec4((_e147 == 0u));
                            phi_3928_ = select(_e208, _e143, _e209);
                            phi_3930_ = select(_e145, _e208, _e209);
                            phi_3932_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e541 = local_5;
                        phi_6584_ = _e541;
                    } else {
                        let _e217 = local;
                        let _e219 = local_1;
                        phi_6584_ = mix(_e217, _e219, vec4(fract(f32())));
                    }
                    let _e222 = phi_6584_;
                    phi_6599_ = _e222;
                    if ((_e111 & 1u) != 0u) {
                        phi_6599_ = vec4<f32>(_e222.x, _e222.y, _e222.z, select(0f, 1f, ((i32((round((_e222.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e239 = phi_6599_;
                    phi_6600_ = _e239;
                    break;
                }
            }
            let _e241 = phi_6600_;
            let _e242 = global_3.member[_e65].member_2;
            let _e243 = (_e242 + 1u);
            let _e247 = global_1.member[_e243].member_7;
            let _e251 = global_1.member[_e243].member_8;
            let _e255 = global_1.member[_e243].member_9;
            let _e259 = global_1.member[_e243].member_10;
            let _e260 = global_3.member[_e65].member_2;
            let _e261 = (_e260 + 1u);
            let _e265 = global_2.member[_e261].member;
            let _e269 = global_2.member[_e261].member_1;
            let _e273 = global_2.member[_e261].member_4;
            let _e277 = global_2.member[_e261].member_6;
            switch i32(0u) {
                default: {
                    let _e283 = local_2;
                    let _e284 = (_e283 * vec2<f32>(_e247, _e251));
                    phi_6700_ = _e284;
                    if !(((_e277 & 2u) != 0u)) {
                        phi_6700_ = (round((_e284 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e290 = phi_6700_;
                    phi_6713_ = _e290;
                    if ((_e277 & 32u) != 0u) {
                        phi_6713_ = (_e290 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e295 = phi_6713_;
                    let _e299 = fma(_e295, _e269, ((vec2<f32>(_e255, _e259) * _e265) * vec2<f32>(-0.25f, -0.25f)));
                    let _e301 = ((_e277 & 16u) != 0u);
                    if _e301 {
                        let _e302 = _e273.xy;
                        let _e304 = (_e302 / _e269);
                        let _e307 = textureSampleGrad(global_5, global_7, (_e299 / _e302), (_e68 / _e304), (_e69 / _e304));
                        phi_9501_ = _e307;
                        break;
                    }
                    phi_6829_ = vec4<f32>();
                    phi_6831_ = vec4<f32>();
                    phi_6833_ = 0u;
                    loop {
                        let _e310 = phi_6829_;
                        let _e312 = phi_6831_;
                        let _e314 = phi_6833_;
                        local_3 = _e312;
                        local_4 = _e310;
                        local_6 = _e312;
                        if (_e314 < select(1u, 2u, _e301)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e318 = vec2<i32>(floor(_e299));
                            let _e320 = vec2<i32>(_e273.xy);
                            let _e323 = (_e320.x - 1i);
                            let _e327 = (_e320.y - 1i);
                            let _e329 = (_e318 + vec2<i32>(0i, 1i));
                            let _e334 = (_e318 + vec2<i32>(1i, 0i));
                            let _e339 = (_e318 + vec2<i32>(1i, 1i));
                            let _e346 = textureLoad(global_5, vec3<i32>(clamp(_e318.x, 0i, _e323), clamp(_e318.y, 0i, _e327), 0i).xy, 0i);
                            let _e349 = textureLoad(global_5, vec3<i32>(clamp(_e329.x, 0i, _e323), clamp(_e329.y, 0i, _e327), 0i).xy, 0i);
                            let _e352 = textureLoad(global_5, vec3<i32>(clamp(_e334.x, 0i, _e323), clamp(_e334.y, 0i, _e327), 0i).xy, 0i);
                            let _e355 = textureLoad(global_5, vec3<i32>(clamp(_e339.x, 0i, _e323), clamp(_e339.y, 0i, _e327), 0i).xy, 0i);
                            let _e357 = (_e299 - vec2<f32>(_e318));
                            let _e375 = mix((mix(_e346, _e352, vec4(_e357.x)) + ((_e349 - _e346) * _e357.y)), (mix(_e355, _e349, vec4((1f - _e357.x))) + ((_e352 - _e355) * (1f - _e357.y))), vec4(step(1f, (_e357.x + _e357.y))));
                            let _e376 = vec4((_e314 == 0u));
                            phi_6829_ = select(_e375, _e310, _e376);
                            phi_6831_ = select(_e312, _e375, _e376);
                            phi_6833_ = (_e314 + 1u);
                        }
                    }
                    if !(_e301) {
                        let _e554 = local_6;
                        phi_9485_ = _e554;
                    } else {
                        let _e384 = local_3;
                        let _e386 = local_4;
                        phi_9485_ = mix(_e384, _e386, vec4(fract(f32())));
                    }
                    let _e389 = phi_9485_;
                    phi_9500_ = _e389;
                    if ((_e277 & 1u) != 0u) {
                        phi_9500_ = vec4<f32>(_e389.x, _e389.y, _e389.z, select(0f, 1f, ((i32((round((_e389.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e406 = phi_9500_;
                    phi_9501_ = _e406;
                    break;
                }
            }
            let _e408 = phi_9501_;
            let _e412 = global.member[_e73].member;
            let _e416 = global.member[_e73].member_3;
            let _e418 = _e241.xyz;
            let _e422 = fma((_e408.xyz - _e418), vec3(_e416.w), _e418);
            let _e426 = fma((_e408.w - _e241.w), _e416.w, _e241.w);
            let _e428 = fma(2.0078433f, step(_e426, -0.50392157f), _e426);
            let _e430 = fma(-2.0078433f, step(1.5039216f, _e428), _e428);
            let _e433 = fma(2.0078433f, step(_e422.x, -1.0039216f), _e422.x);
            let _e438 = fma(2.0078433f, step(_e422.y, -1.0039216f), _e422.y);
            let _e443 = fma(2.0078433f, step(_e422.z, -1.0039216f), _e422.z);
            let _e448 = _e416.xyz;
            let _e451 = fma((_e412.xyz - _e448), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e433), _e433), fma(-2.0078433f, step(1.0039216f, _e438), _e438), fma(-2.0078433f, step(1.0039216f, _e443), _e443), _e430).xyz, _e448);
            let _e453 = fma(_e430, _e412.w, 0f);
            let _e456 = fma(2.0078433f, step(_e451.x, -0.50392157f), _e451.x);
            let _e462 = fma(2.0078433f, step(_e451.y, -0.50392157f), _e451.y);
            let _e468 = fma(2.0078433f, step(_e451.z, -0.50392157f), _e451.z);
            let _e473 = fma(2.0078433f, step(_e453, -0.50392157f), _e453);
            let _e476 = clamp(fma(-2.0078433f, step(1.5039216f, _e473), _e473), 0f, 1f);
            let _e482 = global.member[_e73].member_5[3i];
            if (clamp(_e430, 0f, 1f) < _e482) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = vec4<f32>();
                phi_11536_ = false;
                break;
            }
            let _e484 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e462), _e462), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e468), _e468), 0f, 1f), _e476);
            let _e494 = vec4<f32>(_e484.x, _e484.y, _e484.z, 0.02745098f);
            let _e498 = global_3.member[_e65].member_4;
            phi_11533_ = _e494;
            if (_e498 > 0u) {
                let _e519 = (f32(((_e498 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e494, vec4<f32>((f32(((_e498 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e498 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e498 >> u32(8u)) & 255u)) * 0.003921569f), _e519), vec4(_e519));
            }
            let _e524 = phi_11533_;
            phi_11534_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e476);
            phi_11535_ = _e524;
            phi_11536_ = true;
            break;
        }
    }
    let _e526 = phi_11534_;
    let _e528 = phi_11535_;
    let _e530 = phi_11536_;
    if !(_e530) {
        discard;
    }
    global_13 = _e528;
    global_14 = _e526;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: vec4<f32>, @location(3) @interpolate(flat) param_4: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    function_();
    let _e12 = global_13;
    let _e13 = global_14;
    return FragmentOutput(_e12, _e13);
}
