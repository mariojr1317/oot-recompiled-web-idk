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
    @location(0) member: vec4<f32>,
    @builtin(frag_depth) member_1: f32,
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
var<private> global_13: f32 = 0f;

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
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: f32;

    let _e69 = global_8;
    let _e70 = global_9;
    let _e71 = global_10;
    let _e72 = global_11;
    switch i32(0u) {
        default: {
            let _e75 = dpdx(_e69.z);
            let _e76 = dpdy(_e69.z);
            let _e77 = dpdx(_e70);
            let _e78 = dpdy(_e70);
            let _e82 = global_3.member[_e72].member;
            if (_e69.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e89 = global_6.member_1[1i];
            let _e91 = max(_e69.z, 0f);
            let _e93 = global_7.member_1;
            let _e94 = (_e93 != 0u);
            let _e98 = global.member[_e82].member_7;
            phi_586_ = false;
            if (_e98 != 0i) {
                phi_586_ = !(_e94);
            }
            let _e102 = phi_586_;
            let _e103 = select(((abs(_e75) + abs(_e76)) * _e89), 0f, _e102);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e94 {
                phi_593_ = (_e91 + _e103);
            } else {
                phi_593_ = (_e91 - _e103);
            }
            let _e107 = phi_593_;
            phi_595_ = _e107;
            phi_598_ = 0u;
            loop {
                let _e109 = phi_595_;
                let _e111 = phi_598_;
                local_5 = _e109;
                if (_e111 < 4u) {
                    let _e117 = (0.0005f / f32((1u << u32((_e111 & 31u)))));
                    let _e119 = local[_e111];
                    if (_e111 < 3u) {
                        let _e123 = local[(_e111 + 1u)];
                        phi_616_ = _e123;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e125 = phi_616_;
                    phi_621_ = false;
                    if _e94 {
                        phi_621_ = ((_e91 + _e117) >= _e119);
                    }
                    let _e129 = phi_621_;
                    if _e129 {
                        phi_596_ = max(_e109, min((_e91 + _e117), bitcast<f32>((bitcast<u32>(_e125) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e94) {
                            phi_630_ = ((_e91 - _e117) < _e125);
                        }
                        let _e134 = phi_630_;
                        phi_636_ = _e109;
                        if _e134 {
                            phi_636_ = min(_e109, max((_e91 - _e117), _e119));
                        }
                        let _e139 = phi_636_;
                        phi_596_ = _e139;
                    }
                    let _e147 = phi_596_;
                    local_3 = _e147;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e437 = local_3;
                    phi_595_ = _e437;
                    phi_598_ = (_e111 + 1u);
                }
            }
            let _e152 = global_3.member[_e72].member_2;
            let _e156 = global_1.member[_e152].member_7;
            let _e160 = global_1.member[_e152].member_8;
            let _e164 = global_1.member[_e152].member_9;
            let _e168 = global_1.member[_e152].member_10;
            let _e169 = global_3.member[_e72].member_2;
            let _e173 = global_2.member[_e169].member;
            let _e177 = global_2.member[_e169].member_1;
            let _e181 = global_2.member[_e169].member_4;
            let _e185 = global_2.member[_e169].member_6;
            switch i32(0u) {
                default: {
                    let _e191 = ((_e70 * 1f) * vec2<f32>(_e156, _e160));
                    phi_3844_ = _e191;
                    if !(((_e185 & 2u) != 0u)) {
                        phi_3844_ = (round((_e191 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e197 = phi_3844_;
                    phi_3850_ = _e197;
                    if ((_e185 & 32u) != 0u) {
                        phi_3850_ = (_e197 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e202 = phi_3850_;
                    let _e206 = fma(_e202, _e177, ((vec2<f32>(_e164, _e168) * _e173) * vec2<f32>(-0.25f, -0.25f)));
                    let _e208 = ((_e185 & 16u) != 0u);
                    if _e208 {
                        let _e209 = _e181.xy;
                        let _e211 = (_e209 / _e177);
                        let _e214 = textureSampleGrad(global_4, global_5, (_e206 / _e209), (_e77 / _e211), (_e78 / _e211));
                        phi_6639_ = _e214;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e217 = phi_3967_;
                        let _e219 = phi_3969_;
                        let _e221 = phi_3971_;
                        local_1 = _e219;
                        local_2 = _e217;
                        local_4 = _e219;
                        if (_e221 < select(1u, 2u, _e208)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e225 = vec2<i32>(floor(_e206));
                            let _e227 = vec2<i32>(_e181.xy);
                            let _e230 = (_e227.x - 1i);
                            let _e234 = (_e227.y - 1i);
                            let _e236 = (_e225 + vec2<i32>(0i, 1i));
                            let _e241 = (_e225 + vec2<i32>(1i, 0i));
                            let _e246 = (_e225 + vec2<i32>(1i, 1i));
                            let _e253 = textureLoad(global_4, vec3<i32>(clamp(_e225.x, 0i, _e230), clamp(_e225.y, 0i, _e234), 0i).xy, 0i);
                            let _e256 = textureLoad(global_4, vec3<i32>(clamp(_e236.x, 0i, _e230), clamp(_e236.y, 0i, _e234), 0i).xy, 0i);
                            let _e259 = textureLoad(global_4, vec3<i32>(clamp(_e241.x, 0i, _e230), clamp(_e241.y, 0i, _e234), 0i).xy, 0i);
                            let _e262 = textureLoad(global_4, vec3<i32>(clamp(_e246.x, 0i, _e230), clamp(_e246.y, 0i, _e234), 0i).xy, 0i);
                            let _e264 = (_e206 - vec2<f32>(_e225));
                            let _e282 = mix((mix(_e253, _e259, vec4(_e264.x)) + ((_e256 - _e253) * _e264.y)), (mix(_e262, _e256, vec4((1f - _e264.x))) + ((_e259 - _e262) * (1f - _e264.y))), vec4(step(1f, (_e264.x + _e264.y))));
                            let _e283 = vec4((_e221 == 0u));
                            phi_3967_ = select(_e282, _e217, _e283);
                            phi_3969_ = select(_e219, _e282, _e283);
                            phi_3971_ = (_e221 + 1u);
                        }
                    }
                    if !(_e208) {
                        let _e453 = local_4;
                        phi_6623_ = _e453;
                    } else {
                        let _e291 = local_1;
                        let _e293 = local_2;
                        phi_6623_ = mix(_e291, _e293, vec4(fract(f32())));
                    }
                    let _e296 = phi_6623_;
                    phi_6638_ = _e296;
                    if ((_e185 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e296.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e313 = phi_6638_;
                    phi_6639_ = _e313;
                    break;
                }
            }
            let _e315 = phi_6639_;
            let _e319 = global.member[_e82].member;
            let _e321 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e319.xyz);
            let _e324 = fma(_e315.w, _e319.w, 0f);
            let _e326 = fma(2.0078433f, step(_e324, -0.50392157f), _e324);
            let _e328 = fma(-2.0078433f, step(1.5039216f, _e326), _e326);
            let _e331 = fma(2.0078433f, step(_e321.x, -0.50392157f), _e321.x);
            let _e336 = fma(2.0078433f, step(_e321.y, -0.50392157f), _e321.y);
            let _e341 = fma(2.0078433f, step(_e321.z, -0.50392157f), _e321.z);
            let _e346 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e331), _e331), fma(-2.0078433f, step(1.5039216f, _e336), _e336), fma(-2.0078433f, step(1.5039216f, _e341), _e341), _e328).xyz);
            let _e347 = fma(0f, 0f, _e328);
            let _e350 = fma(2.0078433f, step(_e346.x, -0.50392157f), _e346.x);
            let _e356 = fma(2.0078433f, step(_e346.y, -0.50392157f), _e346.y);
            let _e362 = fma(2.0078433f, step(_e346.z, -0.50392157f), _e346.z);
            let _e367 = fma(2.0078433f, step(_e347, -0.50392157f), _e347);
            let _e371 = clamp(fma(-2.0078433f, step(1.5039216f, _e367), _e367), 0f, 1f);
            let _e375 = global.member[_e82].member_4;
            let _e386 = ((((_e375.xyz * _e71.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e350), _e350), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e356), _e356), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e362), _e362), 0f, 1f), _e367).xyz * (1f - _e71.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e390 = vec4<f32>(_e386.x, _e386.y, _e386.z, _e371);
            let _e395 = vec4<f32>(_e390.x, _e390.y, _e390.z, _e371);
            let _e399 = global_3.member[_e72].member_4;
            phi_11577_ = _e395;
            if (_e399 > 0u) {
                let _e420 = (f32(((_e399 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e395, vec4<f32>((f32(((_e399 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e399 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e399 >> u32(8u)) & 255u)) * 0.003921569f), _e420), vec4(_e420));
            }
            let _e425 = phi_11577_;
            phi_11578_ = _e425;
            let _e460 = local_5;
            phi_11579_ = _e460;
            phi_11580_ = true;
            break;
        }
    }
    let _e427 = phi_11578_;
    let _e429 = phi_11579_;
    let _e431 = phi_11580_;
    if !(_e431) {
        discard;
    }
    global_12 = _e427;
    global_13 = _e429;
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
