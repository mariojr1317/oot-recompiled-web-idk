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
@group(1) @binding(8)
var global_5: sampler;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e59 = global_6;
    let _e60 = global_7;
    let _e61 = global_9;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e60);
            let _e65 = dpdy(_e60);
            let _e69 = global_3.member[_e61].member;
            if (_e59.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e74 = global_3.member[_e61].member_2;
            let _e78 = global_1.member[_e74].member_7;
            let _e82 = global_1.member[_e74].member_8;
            let _e86 = global_1.member[_e74].member_9;
            let _e90 = global_1.member[_e74].member_10;
            let _e91 = global_3.member[_e61].member_2;
            let _e95 = global_2.member[_e91].member;
            let _e99 = global_2.member[_e91].member_1;
            let _e103 = global_2.member[_e91].member_4;
            let _e107 = global_2.member[_e91].member_6;
            switch i32(0u) {
                default: {
                    let _e113 = ((_e60 * 1f) * vec2<f32>(_e78, _e82));
                    phi_3800_ = _e113;
                    if !(((_e107 & 2u) != 0u)) {
                        phi_3800_ = (round((_e113 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e119 = phi_3800_;
                    phi_3806_ = _e119;
                    if ((_e107 & 32u) != 0u) {
                        phi_3806_ = (_e119 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e124 = phi_3806_;
                    let _e128 = fma(_e124, _e99, ((vec2<f32>(_e86, _e90) * _e95) * vec2<f32>(-0.25f, -0.25f)));
                    let _e130 = ((_e107 & 16u) != 0u);
                    if _e130 {
                        let _e131 = _e103.xy;
                        let _e133 = (_e131 / _e99);
                        let _e136 = textureSampleGrad(global_4, global_5, (_e128 / _e131), (_e64 / _e133), (_e65 / _e133));
                        phi_6595_ = _e136;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e139 = phi_3923_;
                        let _e141 = phi_3925_;
                        let _e143 = phi_3927_;
                        local = _e141;
                        local_1 = _e139;
                        local_2 = _e141;
                        if (_e143 < select(1u, 2u, _e130)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e147 = vec2<i32>(floor(_e128));
                            let _e149 = vec2<i32>(_e103.xy);
                            let _e152 = (_e149.x - 1i);
                            let _e156 = (_e149.y - 1i);
                            let _e158 = (_e147 + vec2<i32>(0i, 1i));
                            let _e163 = (_e147 + vec2<i32>(1i, 0i));
                            let _e168 = (_e147 + vec2<i32>(1i, 1i));
                            let _e175 = textureLoad(global_4, vec3<i32>(clamp(_e147.x, 0i, _e152), clamp(_e147.y, 0i, _e156), 0i).xy, 0i);
                            let _e178 = textureLoad(global_4, vec3<i32>(clamp(_e158.x, 0i, _e152), clamp(_e158.y, 0i, _e156), 0i).xy, 0i);
                            let _e181 = textureLoad(global_4, vec3<i32>(clamp(_e163.x, 0i, _e152), clamp(_e163.y, 0i, _e156), 0i).xy, 0i);
                            let _e184 = textureLoad(global_4, vec3<i32>(clamp(_e168.x, 0i, _e152), clamp(_e168.y, 0i, _e156), 0i).xy, 0i);
                            let _e186 = (_e128 - vec2<f32>(_e147));
                            let _e204 = mix((mix(_e175, _e181, vec4(_e186.x)) + ((_e178 - _e175) * _e186.y)), (mix(_e184, _e178, vec4((1f - _e186.x))) + ((_e181 - _e184) * (1f - _e186.y))), vec4(step(1f, (_e186.x + _e186.y))));
                            let _e205 = vec4((_e143 == 0u));
                            phi_3923_ = select(_e204, _e139, _e205);
                            phi_3925_ = select(_e141, _e204, _e205);
                            phi_3927_ = (_e143 + 1u);
                        }
                    }
                    if !(_e130) {
                        let _e371 = local_2;
                        phi_6579_ = _e371;
                    } else {
                        let _e213 = local;
                        let _e215 = local_1;
                        phi_6579_ = mix(_e213, _e215, vec4(fract(f32())));
                    }
                    let _e218 = phi_6579_;
                    phi_6594_ = _e218;
                    if ((_e107 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e218.x, _e218.y, _e218.z, select(0f, 1f, ((i32((round((_e218.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e235 = phi_6594_;
                    phi_6595_ = _e235;
                    break;
                }
            }
            let _e237 = phi_6595_;
            let _e241 = global.member[_e69].member;
            let _e245 = global.member[_e69].member_3;
            let _e250 = global.member[_e69].member_1[0i];
            let _e251 = _e237.xyz;
            let _e252 = _e241.xyz;
            let _e255 = fma((_e251 - _e252), vec3(_e250), _e251);
            let _e258 = fma(_e237.w, _e241.w, 0f);
            let _e260 = fma(2.0078433f, step(_e258, -0.50392157f), _e258);
            let _e262 = fma(-2.0078433f, step(1.5039216f, _e260), _e260);
            let _e265 = fma(2.0078433f, step(_e255.x, -1.0039216f), _e255.x);
            let _e270 = fma(2.0078433f, step(_e255.y, -1.0039216f), _e255.y);
            let _e275 = fma(2.0078433f, step(_e255.z, -1.0039216f), _e255.z);
            let _e279 = _e245.xyz;
            let _e282 = fma((_e252 - _e279), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e265), _e265), fma(-2.0078433f, step(1.0039216f, _e270), _e270), fma(-2.0078433f, step(1.0039216f, _e275), _e275), _e262).xyz, _e279);
            let _e283 = fma(0f, 0f, _e262);
            let _e286 = fma(2.0078433f, step(_e282.x, -0.50392157f), _e282.x);
            let _e292 = fma(2.0078433f, step(_e282.y, -0.50392157f), _e282.y);
            let _e298 = fma(2.0078433f, step(_e282.z, -0.50392157f), _e282.z);
            let _e303 = fma(2.0078433f, step(_e283, -0.50392157f), _e283);
            let _e306 = clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f);
            let _e312 = global.member[_e69].member_5[3i];
            if (clamp(_e262, 0f, 1f) < _e312) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e314 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e286), _e286), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e292), _e292), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e298), _e298), 0f, 1f), _e306);
            let _e324 = vec4<f32>(_e314.x, _e314.y, _e314.z, 0f);
            let _e328 = global_3.member[_e61].member_4;
            phi_11528_ = _e324;
            if (_e328 > 0u) {
                let _e349 = (f32(((_e328 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e324, vec4<f32>((f32(((_e328 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e328 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e328 >> u32(8u)) & 255u)) * 0.003921569f), _e349), vec4(_e349));
            }
            let _e354 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e306);
            phi_11530_ = _e354;
            phi_11531_ = true;
            break;
        }
    }
    let _e356 = phi_11529_;
    let _e358 = phi_11530_;
    let _e360 = phi_11531_;
    if !(_e360) {
        discard;
    }
    global_10 = _e358;
    global_11 = _e356;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e10 = global_10;
    let _e11 = global_11;
    return FragmentOutput(_e10, _e11);
}
