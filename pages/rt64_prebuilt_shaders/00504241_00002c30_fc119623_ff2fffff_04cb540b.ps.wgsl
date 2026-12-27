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
@group(1) @binding(8)
var global_5: sampler;
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e64 = global_7;
    let _e65 = global_8;
    let _e66 = global_10;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e65);
            let _e70 = dpdy(_e65);
            let _e74 = global_3.member[_e66].member;
            if (_e64.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = global_6.member_1;
            let _e80 = _e79.yy;
            let _e82 = global_6.member_2;
            let _e83 = vec2<f32>(_e82, 0f);
            let _e84 = (floor(_e64.xy) + _e83);
            let _e88 = fma(-(floor((_e84 / _e80))), _e80, _e84);
            let _e93 = (select(_e88, (_e88 - _e80), (_e88 > (_e80 - vec2<f32>(0.015625f, 0.015625f)))) - _e83);
            let _e102 = vec2<f32>(_e69.x, _e70.y);
            let _e111 = global_3.member[_e66].member_5;
            let _e115 = global_3.member[_e66].member_6;
            let _e119 = global_3.member[_e66].member_7;
            let _e123 = global_3.member[_e66].member_8;
            let _e124 = vec2<f32>(_e119, _e123);
            phi_672_ = fma(-((vec2<f32>((_e93.x + _e82), _e93.y) % _e80)), _e102, _e65);
            if any((_e124 != vec2<f32>(0f, 0f))) {
                let _e127 = vec2<f32>(_e111, _e115);
                phi_672_ = fma(floor((((_e65 + ((_e69 + _e70) * 0.5f)) - _e127) / (_e124 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e124 == vec2<f32>(0f, 0f)))))), _e124, _e127);
            }
            let _e139 = phi_672_;
            let _e143 = global_3.member[_e66].member_2;
            let _e147 = global_1.member[_e143].member_7;
            let _e151 = global_1.member[_e143].member_8;
            let _e155 = global_1.member[_e143].member_9;
            let _e159 = global_1.member[_e143].member_10;
            let _e160 = global_3.member[_e66].member_2;
            let _e164 = global_2.member[_e160].member;
            let _e168 = global_2.member[_e160].member_1;
            let _e172 = global_2.member[_e160].member_4;
            let _e176 = global_2.member[_e160].member_6;
            let _e178 = ((_e176 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e184 = ((select(_e139, fma(-(min(_e102, vec2<f32>(0f, 0f))), _e80, _e65), vec2(_e178)) * 1f) * vec2<f32>(_e147, _e151));
                    phi_3800_ = _e184;
                    if !(_e178) {
                        phi_3800_ = (round((_e184 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e190 = phi_3800_;
                    phi_3806_ = _e190;
                    if ((_e176 & 32u) != 0u) {
                        phi_3806_ = (_e190 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e195 = phi_3806_;
                    let _e199 = fma(_e195, _e168, ((vec2<f32>(_e155, _e159) * _e164) * vec2<f32>(-0.25f, -0.25f)));
                    let _e201 = ((_e176 & 16u) != 0u);
                    if _e201 {
                        let _e202 = _e172.xy;
                        let _e204 = (_e202 / _e168);
                        let _e207 = textureSampleGrad(global_4, global_5, (_e199 / _e202), (_e69 / _e204), (_e70 / _e204));
                        phi_6595_ = _e207;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e210 = phi_3923_;
                        let _e212 = phi_3925_;
                        let _e214 = phi_3927_;
                        local = _e212;
                        local_1 = _e210;
                        local_2 = _e212;
                        if (_e214 < select(1u, 2u, _e201)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e218 = vec2<i32>(floor(_e199));
                            let _e220 = vec2<i32>(_e172.xy);
                            let _e223 = (_e220.x - 1i);
                            let _e227 = (_e220.y - 1i);
                            let _e229 = (_e218 + vec2<i32>(0i, 1i));
                            let _e234 = (_e218 + vec2<i32>(1i, 0i));
                            let _e239 = (_e218 + vec2<i32>(1i, 1i));
                            let _e246 = textureLoad(global_4, vec3<i32>(clamp(_e218.x, 0i, _e223), clamp(_e218.y, 0i, _e227), 0i).xy, 0i);
                            let _e249 = textureLoad(global_4, vec3<i32>(clamp(_e229.x, 0i, _e223), clamp(_e229.y, 0i, _e227), 0i).xy, 0i);
                            let _e252 = textureLoad(global_4, vec3<i32>(clamp(_e234.x, 0i, _e223), clamp(_e234.y, 0i, _e227), 0i).xy, 0i);
                            let _e255 = textureLoad(global_4, vec3<i32>(clamp(_e239.x, 0i, _e223), clamp(_e239.y, 0i, _e227), 0i).xy, 0i);
                            let _e257 = (_e199 - vec2<f32>(_e218));
                            let _e275 = mix((mix(_e246, _e252, vec4(_e257.x)) + ((_e249 - _e246) * _e257.y)), (mix(_e255, _e249, vec4((1f - _e257.x))) + ((_e252 - _e255) * (1f - _e257.y))), vec4(step(1f, (_e257.x + _e257.y))));
                            let _e276 = vec4((_e214 == 0u));
                            phi_3923_ = select(_e275, _e210, _e276);
                            phi_3925_ = select(_e212, _e275, _e276);
                            phi_3927_ = (_e214 + 1u);
                        }
                    }
                    if !(_e201) {
                        let _e406 = local_2;
                        phi_6579_ = _e406;
                    } else {
                        let _e284 = local;
                        let _e286 = local_1;
                        phi_6579_ = mix(_e284, _e286, vec4(fract(f32())));
                    }
                    let _e289 = phi_6579_;
                    phi_6594_ = _e289;
                    if ((_e176 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e289.x, _e289.y, _e289.z, select(0f, 1f, ((i32((round((_e289.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e306 = phi_6594_;
                    phi_6595_ = _e306;
                    break;
                }
            }
            let _e308 = phi_6595_;
            let _e312 = global.member[_e74].member;
            let _e315 = fma(_e308.xyz, _e312.xyz, vec3<f32>(0f, 0f, 0f));
            let _e318 = fma(_e308.w, _e312.w, 0f);
            let _e321 = fma(2.0078433f, step(_e315.x, -0.50392157f), _e315.x);
            let _e327 = fma(2.0078433f, step(_e315.y, -0.50392157f), _e315.y);
            let _e333 = fma(2.0078433f, step(_e315.z, -0.50392157f), _e315.z);
            let _e338 = fma(2.0078433f, step(_e318, -0.50392157f), _e318);
            let _e341 = clamp(fma(-2.0078433f, step(1.5039216f, _e338), _e338), 0f, 1f);
            let _e346 = global.member[_e74].member_5[3i];
            if (_e341 < _e346) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e348 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e321), _e321), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e327), _e327), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e333), _e333), 0f, 1f), _e341);
            let _e358 = vec4<f32>(_e348.x, _e348.y, _e348.z, 0.02745098f);
            let _e362 = global_3.member[_e66].member_4;
            phi_11528_ = _e358;
            if (_e362 > 0u) {
                let _e383 = (f32(((_e362 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e358, vec4<f32>((f32(((_e362 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e362 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e362 >> u32(8u)) & 255u)) * 0.003921569f), _e383), vec4(_e383));
            }
            let _e388 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e341);
            phi_11530_ = _e388;
            phi_11531_ = true;
            break;
        }
    }
    let _e390 = phi_11529_;
    let _e392 = phi_11530_;
    let _e394 = phi_11531_;
    if !(_e394) {
        discard;
    }
    global_11 = _e392;
    global_12 = _e390;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e10 = global_11;
    let _e11 = global_12;
    return FragmentOutput(_e10, _e11);
}
