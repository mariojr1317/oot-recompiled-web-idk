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
    var phi_6639_: vec4<f32>;
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: f32;

    let _e64 = global_8;
    let _e65 = global_9;
    let _e66 = global_10;
    let _e67 = global_11;
    switch i32(0u) {
        default: {
            let _e70 = dpdx(_e64.z);
            let _e71 = dpdy(_e64.z);
            let _e72 = dpdx(_e65);
            let _e73 = dpdy(_e65);
            let _e77 = global_3.member[_e67].member;
            if (_e64.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e84 = global_6.member_1[1i];
            let _e86 = max(_e64.z, 0f);
            let _e88 = global_7.member_1;
            let _e89 = (_e88 != 0u);
            let _e93 = global.member[_e77].member_7;
            phi_586_ = false;
            if (_e93 != 0i) {
                phi_586_ = !(_e89);
            }
            let _e97 = phi_586_;
            let _e98 = select(((abs(_e70) + abs(_e71)) * _e84), 0f, _e97);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e89 {
                phi_593_ = (_e86 + _e98);
            } else {
                phi_593_ = (_e86 - _e98);
            }
            let _e102 = phi_593_;
            phi_595_ = _e102;
            phi_598_ = 0u;
            loop {
                let _e104 = phi_595_;
                let _e106 = phi_598_;
                local_5 = _e104;
                if (_e106 < 4u) {
                    let _e112 = (0.0005f / f32((1u << u32((_e106 & 31u)))));
                    let _e114 = local[_e106];
                    if (_e106 < 3u) {
                        let _e118 = local[(_e106 + 1u)];
                        phi_616_ = _e118;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e120 = phi_616_;
                    phi_621_ = false;
                    if _e89 {
                        phi_621_ = ((_e86 + _e112) >= _e114);
                    }
                    let _e124 = phi_621_;
                    if _e124 {
                        phi_596_ = max(_e104, min((_e86 + _e112), bitcast<f32>((bitcast<u32>(_e120) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e89) {
                            phi_630_ = ((_e86 - _e112) < _e120);
                        }
                        let _e129 = phi_630_;
                        phi_636_ = _e104;
                        if _e129 {
                            phi_636_ = min(_e104, max((_e86 - _e112), _e114));
                        }
                        let _e134 = phi_636_;
                        phi_596_ = _e134;
                    }
                    let _e142 = phi_596_;
                    local_3 = _e142;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e411 = local_3;
                    phi_595_ = _e411;
                    phi_598_ = (_e106 + 1u);
                }
            }
            let _e147 = global_3.member[_e67].member_2;
            let _e151 = global_1.member[_e147].member_7;
            let _e155 = global_1.member[_e147].member_8;
            let _e159 = global_1.member[_e147].member_9;
            let _e163 = global_1.member[_e147].member_10;
            let _e164 = global_3.member[_e67].member_2;
            let _e168 = global_2.member[_e164].member;
            let _e172 = global_2.member[_e164].member_1;
            let _e176 = global_2.member[_e164].member_4;
            let _e180 = global_2.member[_e164].member_6;
            switch i32(0u) {
                default: {
                    let _e186 = ((_e65 * 1f) * vec2<f32>(_e151, _e155));
                    phi_3844_ = _e186;
                    if !(((_e180 & 2u) != 0u)) {
                        phi_3844_ = (round((_e186 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e192 = phi_3844_;
                    phi_3850_ = _e192;
                    if ((_e180 & 32u) != 0u) {
                        phi_3850_ = (_e192 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e197 = phi_3850_;
                    let _e201 = fma(_e197, _e172, ((vec2<f32>(_e159, _e163) * _e168) * vec2<f32>(-0.25f, -0.25f)));
                    let _e203 = ((_e180 & 16u) != 0u);
                    if _e203 {
                        let _e204 = _e176.xy;
                        let _e206 = (_e204 / _e172);
                        let _e209 = textureSampleGrad(global_4, global_5, (_e201 / _e204), (_e72 / _e206), (_e73 / _e206));
                        phi_6639_ = _e209;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e212 = phi_3967_;
                        let _e214 = phi_3969_;
                        let _e216 = phi_3971_;
                        local_1 = _e214;
                        local_2 = _e212;
                        local_4 = _e214;
                        if (_e216 < select(1u, 2u, _e203)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e220 = vec2<i32>(floor(_e201));
                            let _e222 = vec2<i32>(_e176.xy);
                            let _e223 = (vec2<i32>(1i, 1i) * _e222);
                            let _e226 = (((_e220 % _e223) + _e223) % _e223);
                            let _e228 = (_e223 - vec2<i32>(1i, 1i));
                            let _e230 = select((_e228 - _e226), _e226, (_e226 < _e222));
                            let _e234 = ((((_e220 + vec2<i32>(0i, 1i)) % _e223) + _e223) % _e223);
                            let _e237 = select((_e228 - _e234), _e234, (_e234 < _e222));
                            let _e241 = ((((_e220 + vec2<i32>(1i, 0i)) % _e223) + _e223) % _e223);
                            let _e244 = select((_e228 - _e241), _e241, (_e241 < _e222));
                            let _e248 = ((((_e220 + vec2<i32>(1i, 1i)) % _e223) + _e223) % _e223);
                            let _e251 = select((_e228 - _e248), _e248, (_e248 < _e222));
                            let _e256 = textureLoad(global_4, vec3<i32>(_e230.x, _e230.y, 0i).xy, 0i);
                            let _e261 = textureLoad(global_4, vec3<i32>(_e237.x, _e237.y, 0i).xy, 0i);
                            let _e266 = textureLoad(global_4, vec3<i32>(_e244.x, _e244.y, 0i).xy, 0i);
                            let _e271 = textureLoad(global_4, vec3<i32>(_e251.x, _e251.y, 0i).xy, 0i);
                            let _e273 = (_e201 - vec2<f32>(_e220));
                            let _e291 = mix((mix(_e256, _e266, vec4(_e273.x)) + ((_e261 - _e256) * _e273.y)), (mix(_e271, _e261, vec4((1f - _e273.x))) + ((_e266 - _e271) * (1f - _e273.y))), vec4(step(1f, (_e273.x + _e273.y))));
                            let _e292 = vec4((_e216 == 0u));
                            phi_3967_ = select(_e291, _e212, _e292);
                            phi_3969_ = select(_e214, _e291, _e292);
                            phi_3971_ = (_e216 + 1u);
                        }
                    }
                    if !(_e203) {
                        let _e427 = local_4;
                        phi_6623_ = _e427;
                    } else {
                        let _e300 = local_1;
                        let _e302 = local_2;
                        phi_6623_ = mix(_e300, _e302, vec4(fract(f32())));
                    }
                    let _e305 = phi_6623_;
                    phi_6639_ = _e305;
                    break;
                }
            }
            let _e307 = phi_6639_;
            let _e311 = global.member[_e77].member;
            let _e314 = fma(_e307.xyz, _e66.xyz, vec3<f32>(0f, 0f, 0f));
            let _e316 = fma(0f, 0f, _e66.w);
            let _e318 = fma(2.0078433f, step(_e316, -0.50392157f), _e316);
            let _e320 = fma(-2.0078433f, step(1.5039216f, _e318), _e318);
            let _e323 = fma(2.0078433f, step(_e314.x, -0.50392157f), _e314.x);
            let _e328 = fma(2.0078433f, step(_e314.y, -0.50392157f), _e314.y);
            let _e333 = fma(2.0078433f, step(_e314.z, -0.50392157f), _e314.z);
            let _e339 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e323), _e323), fma(-2.0078433f, step(1.5039216f, _e328), _e328), fma(-2.0078433f, step(1.5039216f, _e333), _e333), _e320).xyz, _e311.xyz, vec3<f32>(0f, 0f, 0f));
            let _e340 = fma(0f, 0f, _e320);
            let _e343 = fma(2.0078433f, step(_e339.x, -0.50392157f), _e339.x);
            let _e349 = fma(2.0078433f, step(_e339.y, -0.50392157f), _e339.y);
            let _e355 = fma(2.0078433f, step(_e339.z, -0.50392157f), _e339.z);
            let _e360 = fma(2.0078433f, step(_e340, -0.50392157f), _e340);
            let _e363 = clamp(fma(-2.0078433f, step(1.5039216f, _e360), _e360), 0f, 1f);
            let _e364 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e343), _e343), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e349), _e349), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e355), _e355), 0f, 1f), _e363);
            let _e369 = vec4<f32>(_e364.x, _e364.y, _e364.z, _e363);
            let _e373 = global_3.member[_e67].member_4;
            phi_11577_ = _e369;
            if (_e373 > 0u) {
                let _e394 = (f32(((_e373 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e369, vec4<f32>((f32(((_e373 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e373 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e373 >> u32(8u)) & 255u)) * 0.003921569f), _e394), vec4(_e394));
            }
            let _e399 = phi_11577_;
            phi_11578_ = _e399;
            let _e433 = local_5;
            phi_11579_ = _e433;
            phi_11580_ = true;
            break;
        }
    }
    let _e401 = phi_11578_;
    let _e403 = phi_11579_;
    let _e405 = phi_11580_;
    if !(_e405) {
        discard;
    }
    global_12 = _e401;
    global_13 = _e403;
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
