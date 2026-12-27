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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_32 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: vec2<f32>,
    member_5: vec2<f32>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
    @builtin(frag_depth) member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<immediate> global_7: type_32;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: f32 = 0f;

fn function_() {
    var local: array<f32, 4>;
    var phi_586_: bool;
    var phi_593_: f32;
    var phi_595_: f32;
    var phi_598_: u32;
    var phi_616_: f32;
    var phi_621_: bool;
    var phi_630_: bool;
    var phi_636_: f32;
    var phi_596_: f32;
    var phi_3844_: vec2<f32>;
    var phi_3850_: vec2<f32>;
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6638_: vec4<f32>;
    var phi_6639_: vec4<f32>;
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: f32;

    let _e72 = global_8;
    let _e73 = global_9;
    let _e74 = global_10;
    let _e75 = global_11;
    switch i32(0u) {
        default: {
            let _e78 = dpdx(_e72.z);
            let _e79 = dpdy(_e72.z);
            let _e80 = dpdx(_e73);
            let _e81 = dpdy(_e73);
            let _e85 = global_3.member[_e75].member;
            if (_e72.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e92 = global_6.member_1[1i];
            let _e94 = max(_e72.z, 0f);
            let _e96 = global_7.member_1;
            let _e97 = (_e96 != 0u);
            let _e101 = global.member[_e85].member_7;
            phi_586_ = false;
            if (_e101 != 0i) {
                phi_586_ = !(_e97);
            }
            let _e105 = phi_586_;
            let _e106 = select(((abs(_e78) + abs(_e79)) * _e92), 0f, _e105);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e97 {
                phi_593_ = (_e94 + _e106);
            } else {
                phi_593_ = (_e94 - _e106);
            }
            let _e110 = phi_593_;
            phi_595_ = _e110;
            phi_598_ = 0u;
            loop {
                let _e112 = phi_595_;
                let _e114 = phi_598_;
                local_5 = _e112;
                if (_e114 < 4u) {
                    let _e120 = (0.0005f / f32((1u << u32((_e114 & 31u)))));
                    let _e122 = local[_e114];
                    if (_e114 < 3u) {
                        let _e126 = local[(_e114 + 1u)];
                        phi_616_ = _e126;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e128 = phi_616_;
                    phi_621_ = false;
                    if _e97 {
                        phi_621_ = ((_e94 + _e120) >= _e122);
                    }
                    let _e132 = phi_621_;
                    if _e132 {
                        phi_596_ = max(_e112, min((_e94 + _e120), bitcast<f32>((bitcast<u32>(_e128) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e97) {
                            phi_630_ = ((_e94 - _e120) < _e128);
                        }
                        let _e137 = phi_630_;
                        phi_636_ = _e112;
                        if _e137 {
                            phi_636_ = min(_e112, max((_e94 - _e120), _e122));
                        }
                        let _e142 = phi_636_;
                        phi_596_ = _e142;
                    }
                    let _e150 = phi_596_;
                    local_3 = _e150;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e462 = local_3;
                    phi_595_ = _e462;
                    phi_598_ = (_e114 + 1u);
                }
            }
            let _e155 = global_3.member[_e75].member_2;
            let _e159 = global_1.member[_e155].member_7;
            let _e163 = global_1.member[_e155].member_8;
            let _e167 = global_1.member[_e155].member_9;
            let _e171 = global_1.member[_e155].member_10;
            let _e172 = global_3.member[_e75].member_2;
            let _e176 = global_2.member[_e172].member;
            let _e180 = global_2.member[_e172].member_1;
            let _e184 = global_2.member[_e172].member_4;
            let _e188 = global_2.member[_e172].member_6;
            switch i32(0u) {
                default: {
                    let _e194 = ((_e73 * 1f) * vec2<f32>(_e159, _e163));
                    phi_3844_ = _e194;
                    if !(((_e188 & 2u) != 0u)) {
                        phi_3844_ = (round((_e194 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e200 = phi_3844_;
                    phi_3850_ = _e200;
                    if ((_e188 & 32u) != 0u) {
                        phi_3850_ = (_e200 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e205 = phi_3850_;
                    let _e209 = fma(_e205, _e180, ((vec2<f32>(_e167, _e171) * _e176) * vec2<f32>(-0.25f, -0.25f)));
                    let _e211 = ((_e188 & 16u) != 0u);
                    if _e211 {
                        let _e212 = _e184.xy;
                        let _e214 = (_e212 / _e180);
                        let _e217 = textureSampleGrad(global_4, global_5, (_e209 / _e212), (_e80 / _e214), (_e81 / _e214));
                        phi_6639_ = _e217;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e220 = phi_3967_;
                        let _e222 = phi_3969_;
                        let _e224 = phi_3971_;
                        local_1 = _e222;
                        local_2 = _e220;
                        local_4 = _e222;
                        if (_e224 < select(1u, 2u, _e211)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e228 = vec2<i32>(floor(_e209));
                            let _e230 = vec2<i32>(_e184.xy);
                            let _e231 = (vec2<i32>(2i, 2i) * _e230);
                            let _e234 = (((_e228 % _e231) + _e231) % _e231);
                            let _e236 = (_e231 - vec2<i32>(1i, 1i));
                            let _e238 = select((_e236 - _e234), _e234, (_e234 < _e230));
                            let _e242 = ((((_e228 + vec2<i32>(0i, 1i)) % _e231) + _e231) % _e231);
                            let _e245 = select((_e236 - _e242), _e242, (_e242 < _e230));
                            let _e249 = ((((_e228 + vec2<i32>(1i, 0i)) % _e231) + _e231) % _e231);
                            let _e252 = select((_e236 - _e249), _e249, (_e249 < _e230));
                            let _e256 = ((((_e228 + vec2<i32>(1i, 1i)) % _e231) + _e231) % _e231);
                            let _e259 = select((_e236 - _e256), _e256, (_e256 < _e230));
                            let _e264 = textureLoad(global_4, vec3<i32>(_e238.x, _e238.y, 0i).xy, 0i);
                            let _e269 = textureLoad(global_4, vec3<i32>(_e245.x, _e245.y, 0i).xy, 0i);
                            let _e274 = textureLoad(global_4, vec3<i32>(_e252.x, _e252.y, 0i).xy, 0i);
                            let _e279 = textureLoad(global_4, vec3<i32>(_e259.x, _e259.y, 0i).xy, 0i);
                            let _e281 = (_e209 - vec2<f32>(_e228));
                            let _e299 = mix((mix(_e264, _e274, vec4(_e281.x)) + ((_e269 - _e264) * _e281.y)), (mix(_e279, _e269, vec4((1f - _e281.x))) + ((_e274 - _e279) * (1f - _e281.y))), vec4(step(1f, (_e281.x + _e281.y))));
                            let _e300 = vec4((_e224 == 0u));
                            phi_3967_ = select(_e299, _e220, _e300);
                            phi_3969_ = select(_e222, _e299, _e300);
                            phi_3971_ = (_e224 + 1u);
                        }
                    }
                    if !(_e211) {
                        let _e478 = local_4;
                        phi_6623_ = _e478;
                    } else {
                        let _e308 = local_1;
                        let _e310 = local_2;
                        phi_6623_ = mix(_e308, _e310, vec4(fract(f32())));
                    }
                    let _e313 = phi_6623_;
                    phi_6638_ = _e313;
                    if ((_e188 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e313.x, _e313.y, _e313.z, select(0f, 1f, ((i32((round((_e313.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e330 = phi_6638_;
                    phi_6639_ = _e330;
                    break;
                }
            }
            let _e332 = phi_6639_;
            let _e336 = global.member[_e85].member;
            let _e339 = fma(_e332.xyz, _e74.xyz, vec3<f32>(0f, 0f, 0f));
            let _e341 = fma(0f, 0f, _e332.w);
            let _e343 = fma(2.0078433f, step(_e341, -0.50392157f), _e341);
            let _e345 = fma(-2.0078433f, step(1.5039216f, _e343), _e343);
            let _e348 = fma(2.0078433f, step(_e339.x, -0.50392157f), _e339.x);
            let _e353 = fma(2.0078433f, step(_e339.y, -0.50392157f), _e339.y);
            let _e358 = fma(2.0078433f, step(_e339.z, -0.50392157f), _e339.z);
            let _e364 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e348), _e348), fma(-2.0078433f, step(1.5039216f, _e353), _e353), fma(-2.0078433f, step(1.5039216f, _e358), _e358), _e345).xyz, _e336.xyz, vec3<f32>(0f, 0f, 0f));
            let _e365 = fma(0f, 0f, _e345);
            let _e368 = fma(2.0078433f, step(_e364.x, -0.50392157f), _e364.x);
            let _e374 = fma(2.0078433f, step(_e364.y, -0.50392157f), _e364.y);
            let _e380 = fma(2.0078433f, step(_e364.z, -0.50392157f), _e364.z);
            let _e385 = fma(2.0078433f, step(_e365, -0.50392157f), _e365);
            let _e389 = clamp(fma(-2.0078433f, step(1.5039216f, _e385), _e385), 0f, 1f);
            let _e393 = global.member[_e85].member_4;
            let _e404 = ((((_e393.xyz * _e74.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e368), _e368), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e374), _e374), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e380), _e380), 0f, 1f), _e385).xyz * (1f - _e74.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e408 = vec4<f32>(_e404.x, _e404.y, _e404.z, _e389);
            let _e418 = vec4<f32>(_e408.x, _e408.y, _e408.z, 0.03137255f);
            let _e422 = global_3.member[_e75].member_4;
            phi_11572_ = _e418;
            if (_e422 > 0u) {
                let _e443 = (f32(((_e422 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e418, vec4<f32>((f32(((_e422 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e422 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e422 >> u32(8u)) & 255u)) * 0.003921569f), _e443), vec4(_e443));
            }
            let _e448 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e389);
            phi_11574_ = _e448;
            let _e486 = local_5;
            phi_11575_ = _e486;
            phi_11576_ = true;
            break;
        }
    }
    let _e450 = phi_11573_;
    let _e452 = phi_11574_;
    let _e454 = phi_11575_;
    let _e456 = phi_11576_;
    if !(_e456) {
        discard;
    }
    global_12 = _e452;
    global_13 = _e450;
    global_14 = _e454;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e11 = global_12;
    let _e12 = global_13;
    let _e13 = global_14;
    return FragmentOutput(_e11, _e12, _e13);
}
