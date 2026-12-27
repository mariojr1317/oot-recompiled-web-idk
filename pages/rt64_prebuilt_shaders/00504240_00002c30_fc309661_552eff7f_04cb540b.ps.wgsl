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

    let _e62 = global_7;
    let _e63 = global_8;
    let _e64 = global_10;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e63);
            let _e68 = dpdy(_e63);
            let _e72 = global_3.member[_e64].member;
            if (_e62.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = global_6.member_1;
            let _e78 = _e77.yy;
            let _e80 = global_6.member_2;
            let _e81 = vec2<f32>(_e80, 0f);
            let _e82 = (floor(_e62.xy) + _e81);
            let _e86 = fma(-(floor((_e82 / _e78))), _e78, _e82);
            let _e91 = (select(_e86, (_e86 - _e78), (_e86 > (_e78 - vec2<f32>(0.015625f, 0.015625f)))) - _e81);
            let _e100 = vec2<f32>(_e67.x, _e68.y);
            let _e109 = global_3.member[_e64].member_5;
            let _e113 = global_3.member[_e64].member_6;
            let _e117 = global_3.member[_e64].member_7;
            let _e121 = global_3.member[_e64].member_8;
            let _e122 = vec2<f32>(_e117, _e121);
            phi_672_ = fma(-((vec2<f32>((_e91.x + _e80), _e91.y) % _e78)), _e100, _e63);
            if any((_e122 != vec2<f32>(0f, 0f))) {
                let _e125 = vec2<f32>(_e109, _e113);
                phi_672_ = fma(floor((((_e63 + ((_e67 + _e68) * 0.5f)) - _e125) / (_e122 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e122 == vec2<f32>(0f, 0f)))))), _e122, _e125);
            }
            let _e137 = phi_672_;
            let _e141 = global_3.member[_e64].member_2;
            let _e145 = global_1.member[_e141].member_7;
            let _e149 = global_1.member[_e141].member_8;
            let _e153 = global_1.member[_e141].member_9;
            let _e157 = global_1.member[_e141].member_10;
            let _e158 = global_3.member[_e64].member_2;
            let _e162 = global_2.member[_e158].member;
            let _e166 = global_2.member[_e158].member_1;
            let _e170 = global_2.member[_e158].member_4;
            let _e174 = global_2.member[_e158].member_6;
            let _e176 = ((_e174 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e182 = ((select(_e137, fma(-(min(_e100, vec2<f32>(0f, 0f))), _e78, _e63), vec2(_e176)) * 1f) * vec2<f32>(_e145, _e149));
                    phi_3800_ = _e182;
                    if !(_e176) {
                        phi_3800_ = (round((_e182 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e188 = phi_3800_;
                    phi_3806_ = _e188;
                    if ((_e174 & 32u) != 0u) {
                        phi_3806_ = (_e188 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e193 = phi_3806_;
                    let _e197 = fma(_e193, _e166, ((vec2<f32>(_e153, _e157) * _e162) * vec2<f32>(-0.25f, -0.25f)));
                    let _e199 = ((_e174 & 16u) != 0u);
                    if _e199 {
                        let _e200 = _e170.xy;
                        let _e202 = (_e200 / _e166);
                        let _e205 = textureSampleGrad(global_4, global_5, (_e197 / _e200), (_e67 / _e202), (_e68 / _e202));
                        phi_6595_ = _e205;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e208 = phi_3923_;
                        let _e210 = phi_3925_;
                        let _e212 = phi_3927_;
                        local = _e210;
                        local_1 = _e208;
                        local_2 = _e210;
                        if (_e212 < select(1u, 2u, _e199)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e216 = vec2<i32>(floor(_e197));
                            let _e218 = vec2<i32>(_e170.xy);
                            let _e221 = (_e218.x - 1i);
                            let _e225 = (_e218.y - 1i);
                            let _e227 = (_e216 + vec2<i32>(0i, 1i));
                            let _e232 = (_e216 + vec2<i32>(1i, 0i));
                            let _e237 = (_e216 + vec2<i32>(1i, 1i));
                            let _e244 = textureLoad(global_4, vec3<i32>(clamp(_e216.x, 0i, _e221), clamp(_e216.y, 0i, _e225), 0i).xy, 0i);
                            let _e247 = textureLoad(global_4, vec3<i32>(clamp(_e227.x, 0i, _e221), clamp(_e227.y, 0i, _e225), 0i).xy, 0i);
                            let _e250 = textureLoad(global_4, vec3<i32>(clamp(_e232.x, 0i, _e221), clamp(_e232.y, 0i, _e225), 0i).xy, 0i);
                            let _e253 = textureLoad(global_4, vec3<i32>(clamp(_e237.x, 0i, _e221), clamp(_e237.y, 0i, _e225), 0i).xy, 0i);
                            let _e255 = (_e197 - vec2<f32>(_e216));
                            let _e273 = mix((mix(_e244, _e250, vec4(_e255.x)) + ((_e247 - _e244) * _e255.y)), (mix(_e253, _e247, vec4((1f - _e255.x))) + ((_e250 - _e253) * (1f - _e255.y))), vec4(step(1f, (_e255.x + _e255.y))));
                            let _e274 = vec4((_e212 == 0u));
                            phi_3923_ = select(_e273, _e208, _e274);
                            phi_3925_ = select(_e210, _e273, _e274);
                            phi_3927_ = (_e212 + 1u);
                        }
                    }
                    if !(_e199) {
                        let _e404 = local_2;
                        phi_6579_ = _e404;
                    } else {
                        let _e282 = local;
                        let _e284 = local_1;
                        phi_6579_ = mix(_e282, _e284, vec4(fract(f32())));
                    }
                    let _e287 = phi_6579_;
                    phi_6594_ = _e287;
                    if ((_e174 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e287.x, _e287.y, _e287.z, select(0f, 1f, ((i32((round((_e287.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e304 = phi_6594_;
                    phi_6595_ = _e304;
                    break;
                }
            }
            let _e306 = phi_6595_;
            let _e310 = global.member[_e72].member;
            let _e314 = global.member[_e72].member_3;
            let _e316 = _e314.xyz;
            let _e319 = fma((_e310.xyz - _e316), _e306.xyz, _e316);
            let _e322 = fma(_e306.w, _e310.w, 0f);
            let _e325 = fma(2.0078433f, step(_e319.x, -0.50392157f), _e319.x);
            let _e331 = fma(2.0078433f, step(_e319.y, -0.50392157f), _e319.y);
            let _e337 = fma(2.0078433f, step(_e319.z, -0.50392157f), _e319.z);
            let _e342 = fma(2.0078433f, step(_e322, -0.50392157f), _e322);
            let _e345 = clamp(fma(-2.0078433f, step(1.5039216f, _e342), _e342), 0f, 1f);
            let _e346 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e325), _e325), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e331), _e331), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e337), _e337), 0f, 1f), _e345);
            let _e356 = vec4<f32>(_e346.x, _e346.y, _e346.z, 0.02745098f);
            let _e360 = global_3.member[_e64].member_4;
            phi_11528_ = _e356;
            if (_e360 > 0u) {
                let _e381 = (f32(((_e360 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e356, vec4<f32>((f32(((_e360 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e360 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e360 >> u32(8u)) & 255u)) * 0.003921569f), _e381), vec4(_e381));
            }
            let _e386 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e345);
            phi_11530_ = _e386;
            phi_11531_ = true;
            break;
        }
    }
    let _e388 = phi_11529_;
    let _e390 = phi_11530_;
    let _e392 = phi_11531_;
    if !(_e392) {
        discard;
    }
    global_11 = _e390;
    global_12 = _e388;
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
