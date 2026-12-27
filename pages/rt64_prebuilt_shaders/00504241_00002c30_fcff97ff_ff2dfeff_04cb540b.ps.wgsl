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

    let _e65 = global_7;
    let _e66 = global_8;
    let _e67 = global_10;
    switch i32(0u) {
        default: {
            let _e70 = dpdx(_e66);
            let _e71 = dpdy(_e66);
            let _e75 = global_3.member[_e67].member;
            if (_e65.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e80 = global_6.member_1;
            let _e81 = _e80.yy;
            let _e83 = global_6.member_2;
            let _e84 = vec2<f32>(_e83, 0f);
            let _e85 = (floor(_e65.xy) + _e84);
            let _e89 = fma(-(floor((_e85 / _e81))), _e81, _e85);
            let _e94 = (select(_e89, (_e89 - _e81), (_e89 > (_e81 - vec2<f32>(0.015625f, 0.015625f)))) - _e84);
            let _e103 = vec2<f32>(_e70.x, _e71.y);
            let _e112 = global_3.member[_e67].member_5;
            let _e116 = global_3.member[_e67].member_6;
            let _e120 = global_3.member[_e67].member_7;
            let _e124 = global_3.member[_e67].member_8;
            let _e125 = vec2<f32>(_e120, _e124);
            phi_672_ = fma(-((vec2<f32>((_e94.x + _e83), _e94.y) % _e81)), _e103, _e66);
            if any((_e125 != vec2<f32>(0f, 0f))) {
                let _e128 = vec2<f32>(_e112, _e116);
                phi_672_ = fma(floor((((_e66 + ((_e70 + _e71) * 0.5f)) - _e128) / (_e125 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e125 == vec2<f32>(0f, 0f)))))), _e125, _e128);
            }
            let _e140 = phi_672_;
            let _e144 = global_3.member[_e67].member_2;
            let _e148 = global_1.member[_e144].member_7;
            let _e152 = global_1.member[_e144].member_8;
            let _e156 = global_1.member[_e144].member_9;
            let _e160 = global_1.member[_e144].member_10;
            let _e161 = global_3.member[_e67].member_2;
            let _e165 = global_2.member[_e161].member;
            let _e169 = global_2.member[_e161].member_1;
            let _e173 = global_2.member[_e161].member_4;
            let _e177 = global_2.member[_e161].member_6;
            let _e179 = ((_e177 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e185 = ((select(_e140, fma(-(min(_e103, vec2<f32>(0f, 0f))), _e81, _e66), vec2(_e179)) * 1f) * vec2<f32>(_e148, _e152));
                    phi_3800_ = _e185;
                    if !(_e179) {
                        phi_3800_ = (round((_e185 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e191 = phi_3800_;
                    phi_3806_ = _e191;
                    if ((_e177 & 32u) != 0u) {
                        phi_3806_ = (_e191 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e196 = phi_3806_;
                    let _e200 = fma(_e196, _e169, ((vec2<f32>(_e156, _e160) * _e165) * vec2<f32>(-0.25f, -0.25f)));
                    let _e202 = ((_e177 & 16u) != 0u);
                    if _e202 {
                        let _e203 = _e173.xy;
                        let _e205 = (_e203 / _e169);
                        let _e208 = textureSampleGrad(global_4, global_5, (_e200 / _e203), (_e70 / _e205), (_e71 / _e205));
                        phi_6595_ = _e208;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e211 = phi_3923_;
                        let _e213 = phi_3925_;
                        let _e215 = phi_3927_;
                        local = _e213;
                        local_1 = _e211;
                        local_2 = _e213;
                        if (_e215 < select(1u, 2u, _e202)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e219 = vec2<i32>(floor(_e200));
                            let _e221 = vec2<i32>(_e173.xy);
                            let _e224 = (_e221.x - 1i);
                            let _e228 = (_e221.y - 1i);
                            let _e230 = (_e219 + vec2<i32>(0i, 1i));
                            let _e235 = (_e219 + vec2<i32>(1i, 0i));
                            let _e240 = (_e219 + vec2<i32>(1i, 1i));
                            let _e247 = textureLoad(global_4, vec3<i32>(clamp(_e219.x, 0i, _e224), clamp(_e219.y, 0i, _e228), 0i).xy, 0i);
                            let _e250 = textureLoad(global_4, vec3<i32>(clamp(_e230.x, 0i, _e224), clamp(_e230.y, 0i, _e228), 0i).xy, 0i);
                            let _e253 = textureLoad(global_4, vec3<i32>(clamp(_e235.x, 0i, _e224), clamp(_e235.y, 0i, _e228), 0i).xy, 0i);
                            let _e256 = textureLoad(global_4, vec3<i32>(clamp(_e240.x, 0i, _e224), clamp(_e240.y, 0i, _e228), 0i).xy, 0i);
                            let _e258 = (_e200 - vec2<f32>(_e219));
                            let _e276 = mix((mix(_e247, _e253, vec4(_e258.x)) + ((_e250 - _e247) * _e258.y)), (mix(_e256, _e250, vec4((1f - _e258.x))) + ((_e253 - _e256) * (1f - _e258.y))), vec4(step(1f, (_e258.x + _e258.y))));
                            let _e277 = vec4((_e215 == 0u));
                            phi_3923_ = select(_e276, _e211, _e277);
                            phi_3925_ = select(_e213, _e276, _e277);
                            phi_3927_ = (_e215 + 1u);
                        }
                    }
                    if !(_e202) {
                        let _e406 = local_2;
                        phi_6579_ = _e406;
                    } else {
                        let _e285 = local;
                        let _e287 = local_1;
                        phi_6579_ = mix(_e285, _e287, vec4(fract(f32())));
                    }
                    let _e290 = phi_6579_;
                    phi_6594_ = _e290;
                    if ((_e177 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e290.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e307 = phi_6594_;
                    phi_6595_ = _e307;
                    break;
                }
            }
            let _e309 = phi_6595_;
            let _e313 = global.member[_e75].member;
            let _e315 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e313.xyz);
            let _e318 = fma(_e309.w, _e313.w, 0f);
            let _e321 = fma(2.0078433f, step(_e315.x, -0.50392157f), _e315.x);
            let _e327 = fma(2.0078433f, step(_e315.y, -0.50392157f), _e315.y);
            let _e333 = fma(2.0078433f, step(_e315.z, -0.50392157f), _e315.z);
            let _e338 = fma(2.0078433f, step(_e318, -0.50392157f), _e318);
            let _e341 = clamp(fma(-2.0078433f, step(1.5039216f, _e338), _e338), 0f, 1f);
            let _e346 = global.member[_e75].member_5[3i];
            if (_e341 < _e346) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e348 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e321), _e321), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e327), _e327), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e333), _e333), 0f, 1f), _e341);
            let _e358 = vec4<f32>(_e348.x, _e348.y, _e348.z, 0.02745098f);
            let _e362 = global_3.member[_e67].member_4;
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
