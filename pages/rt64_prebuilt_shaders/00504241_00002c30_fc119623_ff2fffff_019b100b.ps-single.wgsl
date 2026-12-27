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
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e61 = global_7;
    let _e62 = global_8;
    let _e63 = global_10;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e76 = global_6.member_1;
            let _e77 = _e76.yy;
            let _e79 = global_6.member_2;
            let _e80 = vec2<f32>(_e79, 0f);
            let _e81 = (floor(_e61.xy) + _e80);
            let _e85 = fma(-(floor((_e81 / _e77))), _e77, _e81);
            let _e90 = (select(_e85, (_e85 - _e77), (_e85 > (_e77 - vec2<f32>(0.015625f, 0.015625f)))) - _e80);
            let _e99 = vec2<f32>(_e66.x, _e67.y);
            let _e108 = global_3.member[_e63].member_5;
            let _e112 = global_3.member[_e63].member_6;
            let _e116 = global_3.member[_e63].member_7;
            let _e120 = global_3.member[_e63].member_8;
            let _e121 = vec2<f32>(_e116, _e120);
            phi_672_ = fma(-((vec2<f32>((_e90.x + _e79), _e90.y) % _e77)), _e99, _e62);
            if any((_e121 != vec2<f32>(0f, 0f))) {
                let _e124 = vec2<f32>(_e108, _e112);
                phi_672_ = fma(floor((((_e62 + ((_e66 + _e67) * 0.5f)) - _e124) / (_e121 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e121 == vec2<f32>(0f, 0f)))))), _e121, _e124);
            }
            let _e136 = phi_672_;
            let _e140 = global_3.member[_e63].member_2;
            let _e144 = global_1.member[_e140].member_7;
            let _e148 = global_1.member[_e140].member_8;
            let _e152 = global_1.member[_e140].member_9;
            let _e156 = global_1.member[_e140].member_10;
            let _e157 = global_3.member[_e63].member_2;
            let _e161 = global_2.member[_e157].member;
            let _e165 = global_2.member[_e157].member_1;
            let _e169 = global_2.member[_e157].member_4;
            let _e173 = global_2.member[_e157].member_6;
            let _e175 = ((_e173 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e181 = ((select(_e136, fma(-(min(_e99, vec2<f32>(0f, 0f))), _e77, _e62), vec2(_e175)) * 1f) * vec2<f32>(_e144, _e148));
                    phi_3800_ = _e181;
                    if !(_e175) {
                        phi_3800_ = (round((_e181 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e187 = phi_3800_;
                    phi_3806_ = _e187;
                    if ((_e173 & 32u) != 0u) {
                        phi_3806_ = (_e187 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e192 = phi_3806_;
                    let _e196 = fma(_e192, _e165, ((vec2<f32>(_e152, _e156) * _e161) * vec2<f32>(-0.25f, -0.25f)));
                    let _e198 = ((_e173 & 16u) != 0u);
                    if _e198 {
                        let _e199 = _e169.xy;
                        let _e201 = (_e199 / _e165);
                        let _e204 = textureSampleGrad(global_4, global_5, (_e196 / _e199), (_e66 / _e201), (_e67 / _e201));
                        phi_6595_ = _e204;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e207 = phi_3923_;
                        let _e209 = phi_3925_;
                        let _e211 = phi_3927_;
                        local = _e209;
                        local_1 = _e207;
                        local_2 = _e209;
                        if (_e211 < select(1u, 2u, _e198)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e215 = vec2<i32>(floor(_e196));
                            let _e217 = vec2<i32>(_e169.xy);
                            let _e218 = (vec2<i32>(1i, 1i) * _e217);
                            let _e221 = (((_e215 % _e218) + _e218) % _e218);
                            let _e223 = (_e218 - vec2<i32>(1i, 1i));
                            let _e229 = (_e217.y - 1i);
                            let _e231 = (_e215 + vec2<i32>(0i, 1i));
                            let _e234 = (((_e231 % _e218) + _e218) % _e218);
                            let _e241 = (_e215 + vec2<i32>(1i, 0i));
                            let _e244 = (((_e241 % _e218) + _e218) % _e218);
                            let _e251 = (_e215 + vec2<i32>(1i, 1i));
                            let _e254 = (((_e251 % _e218) + _e218) % _e218);
                            let _e263 = textureLoad(global_4, vec3<i32>(select((_e223 - _e221), _e221, (_e221 < _e217)).x, clamp(_e215.y, 0i, _e229), 0i).xy, 0i);
                            let _e266 = textureLoad(global_4, vec3<i32>(select((_e223 - _e234), _e234, (_e234 < _e217)).x, clamp(_e231.y, 0i, _e229), 0i).xy, 0i);
                            let _e269 = textureLoad(global_4, vec3<i32>(select((_e223 - _e244), _e244, (_e244 < _e217)).x, clamp(_e241.y, 0i, _e229), 0i).xy, 0i);
                            let _e272 = textureLoad(global_4, vec3<i32>(select((_e223 - _e254), _e254, (_e254 < _e217)).x, clamp(_e251.y, 0i, _e229), 0i).xy, 0i);
                            let _e274 = (_e196 - vec2<f32>(_e215));
                            let _e292 = mix((mix(_e263, _e269, vec4(_e274.x)) + ((_e266 - _e263) * _e274.y)), (mix(_e272, _e266, vec4((1f - _e274.x))) + ((_e269 - _e272) * (1f - _e274.y))), vec4(step(1f, (_e274.x + _e274.y))));
                            let _e293 = vec4((_e211 == 0u));
                            phi_3923_ = select(_e292, _e207, _e293);
                            phi_3925_ = select(_e209, _e292, _e293);
                            phi_3927_ = (_e211 + 1u);
                        }
                    }
                    if !(_e198) {
                        let _e416 = local_2;
                        phi_6579_ = _e416;
                    } else {
                        let _e301 = local;
                        let _e303 = local_1;
                        phi_6579_ = mix(_e301, _e303, vec4(fract(f32())));
                    }
                    let _e306 = phi_6579_;
                    phi_6594_ = _e306;
                    if ((_e173 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e306.x, _e306.y, _e306.z, select(0f, 1f, ((i32((round((_e306.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e323 = phi_6594_;
                    phi_6595_ = _e323;
                    break;
                }
            }
            let _e325 = phi_6595_;
            let _e329 = global.member[_e71].member;
            let _e332 = fma(_e325.xyz, _e329.xyz, vec3<f32>(0f, 0f, 0f));
            let _e335 = fma(_e325.w, _e329.w, 0f);
            let _e338 = fma(2.0078433f, step(_e332.x, -0.50392157f), _e332.x);
            let _e344 = fma(2.0078433f, step(_e332.y, -0.50392157f), _e332.y);
            let _e350 = fma(2.0078433f, step(_e332.z, -0.50392157f), _e332.z);
            let _e355 = fma(2.0078433f, step(_e335, -0.50392157f), _e335);
            let _e358 = clamp(fma(-2.0078433f, step(1.5039216f, _e355), _e355), 0f, 1f);
            let _e363 = global.member[_e71].member_5[3i];
            if (_e358 < _e363) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e365 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e338), _e338), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e344), _e344), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e350), _e350), 0f, 1f), _e358);
            let _e370 = vec4<f32>(_e365.x, _e365.y, _e365.z, _e358);
            let _e374 = global_3.member[_e63].member_4;
            phi_11533_ = _e370;
            if (_e374 > 0u) {
                let _e395 = (f32(((_e374 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e370, vec4<f32>((f32(((_e374 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e374 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e374 >> u32(8u)) & 255u)) * 0.003921569f), _e395), vec4(_e395));
            }
            let _e400 = phi_11533_;
            phi_11534_ = _e400;
            phi_11535_ = true;
            break;
        }
    }
    let _e402 = phi_11534_;
    let _e404 = phi_11535_;
    if !(_e404) {
        discard;
    }
    global_11 = _e402;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
