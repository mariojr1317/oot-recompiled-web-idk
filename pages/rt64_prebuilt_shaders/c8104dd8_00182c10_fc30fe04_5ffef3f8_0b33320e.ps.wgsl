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

    let _e73 = global_8;
    let _e74 = global_9;
    let _e75 = global_10;
    let _e76 = global_11;
    switch i32(0u) {
        default: {
            let _e79 = dpdx(_e73.z);
            let _e80 = dpdy(_e73.z);
            let _e81 = dpdx(_e74);
            let _e82 = dpdy(_e74);
            let _e86 = global_3.member[_e76].member;
            if (_e73.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e93 = global_6.member_1[1i];
            let _e95 = max(_e73.z, 0f);
            let _e97 = global_7.member_1;
            let _e98 = (_e97 != 0u);
            let _e102 = global.member[_e86].member_7;
            phi_586_ = false;
            if (_e102 != 0i) {
                phi_586_ = !(_e98);
            }
            let _e106 = phi_586_;
            let _e107 = select(((abs(_e79) + abs(_e80)) * _e93), 0f, _e106);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e98 {
                phi_593_ = (_e95 + _e107);
            } else {
                phi_593_ = (_e95 - _e107);
            }
            let _e111 = phi_593_;
            phi_595_ = _e111;
            phi_598_ = 0u;
            loop {
                let _e113 = phi_595_;
                let _e115 = phi_598_;
                local_5 = _e113;
                if (_e115 < 4u) {
                    let _e121 = (0.0005f / f32((1u << u32((_e115 & 31u)))));
                    let _e123 = local[_e115];
                    if (_e115 < 3u) {
                        let _e127 = local[(_e115 + 1u)];
                        phi_616_ = _e127;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e129 = phi_616_;
                    phi_621_ = false;
                    if _e98 {
                        phi_621_ = ((_e95 + _e121) >= _e123);
                    }
                    let _e133 = phi_621_;
                    if _e133 {
                        phi_596_ = max(_e113, min((_e95 + _e121), bitcast<f32>((bitcast<u32>(_e129) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e98) {
                            phi_630_ = ((_e95 - _e121) < _e129);
                        }
                        let _e138 = phi_630_;
                        phi_636_ = _e113;
                        if _e138 {
                            phi_636_ = min(_e113, max((_e95 - _e121), _e123));
                        }
                        let _e143 = phi_636_;
                        phi_596_ = _e143;
                    }
                    let _e151 = phi_596_;
                    local_3 = _e151;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e475 = local_3;
                    phi_595_ = _e475;
                    phi_598_ = (_e115 + 1u);
                }
            }
            let _e156 = global_3.member[_e76].member_2;
            let _e160 = global_1.member[_e156].member_7;
            let _e164 = global_1.member[_e156].member_8;
            let _e168 = global_1.member[_e156].member_9;
            let _e172 = global_1.member[_e156].member_10;
            let _e173 = global_3.member[_e76].member_2;
            let _e177 = global_2.member[_e173].member;
            let _e181 = global_2.member[_e173].member_1;
            let _e185 = global_2.member[_e173].member_4;
            let _e189 = global_2.member[_e173].member_6;
            switch i32(0u) {
                default: {
                    let _e195 = ((_e74 * 1f) * vec2<f32>(_e160, _e164));
                    phi_3844_ = _e195;
                    if !(((_e189 & 2u) != 0u)) {
                        phi_3844_ = (round((_e195 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e201 = phi_3844_;
                    phi_3850_ = _e201;
                    if ((_e189 & 32u) != 0u) {
                        phi_3850_ = (_e201 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e206 = phi_3850_;
                    let _e210 = fma(_e206, _e181, ((vec2<f32>(_e168, _e172) * _e177) * vec2<f32>(-0.25f, -0.25f)));
                    let _e212 = ((_e189 & 16u) != 0u);
                    if _e212 {
                        let _e213 = _e185.xy;
                        let _e215 = (_e213 / _e181);
                        let _e218 = textureSampleGrad(global_4, global_5, (_e210 / _e213), (_e81 / _e215), (_e82 / _e215));
                        phi_6639_ = _e218;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e221 = phi_3967_;
                        let _e223 = phi_3969_;
                        let _e225 = phi_3971_;
                        local_1 = _e223;
                        local_2 = _e221;
                        local_4 = _e223;
                        if (_e225 < select(1u, 2u, _e212)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e229 = vec2<i32>(floor(_e210));
                            let _e231 = vec2<i32>(_e185.xy);
                            let _e232 = (vec2<i32>(2i, 1i) * _e231);
                            let _e235 = (((_e229 % _e232) + _e232) % _e232);
                            let _e237 = (_e232 - vec2<i32>(1i, 1i));
                            let _e243 = (_e231.y - 1i);
                            let _e245 = (_e229 + vec2<i32>(0i, 1i));
                            let _e248 = (((_e245 % _e232) + _e232) % _e232);
                            let _e255 = (_e229 + vec2<i32>(1i, 0i));
                            let _e258 = (((_e255 % _e232) + _e232) % _e232);
                            let _e265 = (_e229 + vec2<i32>(1i, 1i));
                            let _e268 = (((_e265 % _e232) + _e232) % _e232);
                            let _e277 = textureLoad(global_4, vec3<i32>(select((_e237 - _e235), _e235, (_e235 < _e231)).x, clamp(_e229.y, 0i, _e243), 0i).xy, 0i);
                            let _e280 = textureLoad(global_4, vec3<i32>(select((_e237 - _e248), _e248, (_e248 < _e231)).x, clamp(_e245.y, 0i, _e243), 0i).xy, 0i);
                            let _e283 = textureLoad(global_4, vec3<i32>(select((_e237 - _e258), _e258, (_e258 < _e231)).x, clamp(_e255.y, 0i, _e243), 0i).xy, 0i);
                            let _e286 = textureLoad(global_4, vec3<i32>(select((_e237 - _e268), _e268, (_e268 < _e231)).x, clamp(_e265.y, 0i, _e243), 0i).xy, 0i);
                            let _e288 = (_e210 - vec2<f32>(_e229));
                            let _e306 = mix((mix(_e277, _e283, vec4(_e288.x)) + ((_e280 - _e277) * _e288.y)), (mix(_e286, _e280, vec4((1f - _e288.x))) + ((_e283 - _e286) * (1f - _e288.y))), vec4(step(1f, (_e288.x + _e288.y))));
                            let _e307 = vec4((_e225 == 0u));
                            phi_3967_ = select(_e306, _e221, _e307);
                            phi_3969_ = select(_e223, _e306, _e307);
                            phi_3971_ = (_e225 + 1u);
                        }
                    }
                    if !(_e212) {
                        let _e491 = local_4;
                        phi_6623_ = _e491;
                    } else {
                        let _e315 = local_1;
                        let _e317 = local_2;
                        phi_6623_ = mix(_e315, _e317, vec4(fract(f32())));
                    }
                    let _e320 = phi_6623_;
                    phi_6638_ = _e320;
                    if ((_e189 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e320.x, _e320.y, _e320.z, select(0f, 1f, ((i32((round((_e320.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e337 = phi_6638_;
                    phi_6639_ = _e337;
                    break;
                }
            }
            let _e339 = phi_6639_;
            let _e343 = global.member[_e86].member;
            let _e347 = global.member[_e86].member_3;
            let _e349 = _e347.xyz;
            let _e352 = fma((_e343.xyz - _e349), _e339.xyz, _e349);
            let _e354 = fma(0f, 0f, _e339.w);
            let _e356 = fma(2.0078433f, step(_e354, -0.50392157f), _e354);
            let _e358 = fma(-2.0078433f, step(1.5039216f, _e356), _e356);
            let _e361 = fma(2.0078433f, step(_e352.x, -0.50392157f), _e352.x);
            let _e366 = fma(2.0078433f, step(_e352.y, -0.50392157f), _e352.y);
            let _e371 = fma(2.0078433f, step(_e352.z, -0.50392157f), _e352.z);
            let _e377 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e361), _e361), fma(-2.0078433f, step(1.5039216f, _e366), _e366), fma(-2.0078433f, step(1.5039216f, _e371), _e371), _e358).xyz, _e75.xyz, vec3<f32>(0f, 0f, 0f));
            let _e378 = fma(0f, 0f, _e358);
            let _e381 = fma(2.0078433f, step(_e377.x, -0.50392157f), _e377.x);
            let _e387 = fma(2.0078433f, step(_e377.y, -0.50392157f), _e377.y);
            let _e393 = fma(2.0078433f, step(_e377.z, -0.50392157f), _e377.z);
            let _e398 = fma(2.0078433f, step(_e378, -0.50392157f), _e378);
            let _e402 = clamp(fma(-2.0078433f, step(1.5039216f, _e398), _e398), 0f, 1f);
            let _e406 = global.member[_e86].member_4;
            let _e417 = ((((_e406.xyz * _e75.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e381), _e381), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e387), _e387), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e393), _e393), 0f, 1f), _e398).xyz * (1f - _e75.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e421 = vec4<f32>(_e417.x, _e417.y, _e417.z, _e402);
            let _e431 = vec4<f32>(_e421.x, _e421.y, _e421.z, 0.03137255f);
            let _e435 = global_3.member[_e76].member_4;
            phi_11572_ = _e431;
            if (_e435 > 0u) {
                let _e456 = (f32(((_e435 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e431, vec4<f32>((f32(((_e435 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e435 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e435 >> u32(8u)) & 255u)) * 0.003921569f), _e456), vec4(_e456));
            }
            let _e461 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e402);
            phi_11574_ = _e461;
            let _e499 = local_5;
            phi_11575_ = _e499;
            phi_11576_ = true;
            break;
        }
    }
    let _e463 = phi_11573_;
    let _e465 = phi_11574_;
    let _e467 = phi_11575_;
    let _e469 = phi_11576_;
    if !(_e469) {
        discard;
    }
    global_12 = _e465;
    global_13 = _e463;
    global_14 = _e467;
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
