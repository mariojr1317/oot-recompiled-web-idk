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
    let _e61 = global_8;
    let _e62 = global_9;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e60);
            let _e66 = dpdy(_e60);
            let _e70 = global_3.member[_e62].member;
            if (_e59.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_2;
            let _e79 = global_1.member[_e75].member_7;
            let _e83 = global_1.member[_e75].member_8;
            let _e87 = global_1.member[_e75].member_9;
            let _e91 = global_1.member[_e75].member_10;
            let _e92 = global_3.member[_e62].member_2;
            let _e96 = global_2.member[_e92].member;
            let _e100 = global_2.member[_e92].member_1;
            let _e104 = global_2.member[_e92].member_4;
            let _e108 = global_2.member[_e92].member_6;
            switch i32(0u) {
                default: {
                    let _e114 = ((_e60 * 1f) * vec2<f32>(_e79, _e83));
                    phi_3800_ = _e114;
                    if !(((_e108 & 2u) != 0u)) {
                        phi_3800_ = (round((_e114 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e120 = phi_3800_;
                    phi_3806_ = _e120;
                    if ((_e108 & 32u) != 0u) {
                        phi_3806_ = (_e120 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e125 = phi_3806_;
                    let _e129 = fma(_e125, _e100, ((vec2<f32>(_e87, _e91) * _e96) * vec2<f32>(-0.25f, -0.25f)));
                    let _e131 = ((_e108 & 16u) != 0u);
                    if _e131 {
                        let _e132 = _e104.xy;
                        let _e134 = (_e132 / _e100);
                        let _e137 = textureSampleGrad(global_4, global_5, (_e129 / _e132), (_e65 / _e134), (_e66 / _e134));
                        phi_6595_ = _e137;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e140 = phi_3923_;
                        let _e142 = phi_3925_;
                        let _e144 = phi_3927_;
                        local = _e142;
                        local_1 = _e140;
                        local_2 = _e142;
                        if (_e144 < select(1u, 2u, _e131)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e148 = vec2<i32>(floor(_e129));
                            let _e150 = vec2<i32>(_e104.xy);
                            let _e151 = (vec2<i32>(1i, 1i) * _e150);
                            let _e154 = (((_e148 % _e151) + _e151) % _e151);
                            let _e156 = (_e151 - vec2<i32>(1i, 1i));
                            let _e158 = select((_e156 - _e154), _e154, (_e154 < _e150));
                            let _e162 = ((((_e148 + vec2<i32>(0i, 1i)) % _e151) + _e151) % _e151);
                            let _e165 = select((_e156 - _e162), _e162, (_e162 < _e150));
                            let _e169 = ((((_e148 + vec2<i32>(1i, 0i)) % _e151) + _e151) % _e151);
                            let _e172 = select((_e156 - _e169), _e169, (_e169 < _e150));
                            let _e176 = ((((_e148 + vec2<i32>(1i, 1i)) % _e151) + _e151) % _e151);
                            let _e179 = select((_e156 - _e176), _e176, (_e176 < _e150));
                            let _e184 = textureLoad(global_4, vec3<i32>(_e158.x, _e158.y, 0i).xy, 0i);
                            let _e189 = textureLoad(global_4, vec3<i32>(_e165.x, _e165.y, 0i).xy, 0i);
                            let _e194 = textureLoad(global_4, vec3<i32>(_e172.x, _e172.y, 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(_e179.x, _e179.y, 0i).xy, 0i);
                            let _e201 = (_e129 - vec2<f32>(_e148));
                            let _e219 = mix((mix(_e184, _e194, vec4(_e201.x)) + ((_e189 - _e184) * _e201.y)), (mix(_e199, _e189, vec4((1f - _e201.x))) + ((_e194 - _e199) * (1f - _e201.y))), vec4(step(1f, (_e201.x + _e201.y))));
                            let _e220 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e219, _e140, _e220);
                            phi_3925_ = select(_e142, _e219, _e220);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e384 = local_2;
                        phi_6579_ = _e384;
                    } else {
                        let _e228 = local;
                        let _e230 = local_1;
                        phi_6579_ = mix(_e228, _e230, vec4(fract(f32())));
                    }
                    let _e233 = phi_6579_;
                    phi_6594_ = _e233;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e233.x, _e233.y, _e233.z, select(0f, 1f, ((i32((round((_e233.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e250 = phi_6594_;
                    phi_6595_ = _e250;
                    break;
                }
            }
            let _e252 = phi_6595_;
            let _e256 = global.member[_e70].member;
            let _e259 = fma(_e252.xyz, _e256.xyz, vec3<f32>(0f, 0f, 0f));
            let _e261 = fma(0f, 0f, _e252.w);
            let _e263 = fma(2.0078433f, step(_e261, -0.50392157f), _e261);
            let _e265 = fma(-2.0078433f, step(1.5039216f, _e263), _e263);
            let _e268 = fma(2.0078433f, step(_e259.x, -0.50392157f), _e259.x);
            let _e273 = fma(2.0078433f, step(_e259.y, -0.50392157f), _e259.y);
            let _e278 = fma(2.0078433f, step(_e259.z, -0.50392157f), _e259.z);
            let _e283 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e268), _e268), fma(-2.0078433f, step(1.5039216f, _e273), _e273), fma(-2.0078433f, step(1.5039216f, _e278), _e278), _e265).xyz);
            let _e284 = fma(0f, 0f, _e265);
            let _e287 = fma(2.0078433f, step(_e283.x, -0.50392157f), _e283.x);
            let _e293 = fma(2.0078433f, step(_e283.y, -0.50392157f), _e283.y);
            let _e299 = fma(2.0078433f, step(_e283.z, -0.50392157f), _e283.z);
            let _e304 = fma(2.0078433f, step(_e284, -0.50392157f), _e284);
            let _e308 = clamp(fma(-2.0078433f, step(1.5039216f, _e304), _e304), 0f, 1f);
            let _e312 = global.member[_e70].member_4;
            let _e323 = ((((_e312.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e299), _e299), 0f, 1f), _e304).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e327 = vec4<f32>(_e323.x, _e323.y, _e323.z, _e308);
            let _e337 = vec4<f32>(_e327.x, _e327.y, _e327.z, 0.03137255f);
            let _e341 = global_3.member[_e62].member_4;
            phi_11528_ = _e337;
            if (_e341 > 0u) {
                let _e362 = (f32(((_e341 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e337, vec4<f32>((f32(((_e341 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e341 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e341 >> u32(8u)) & 255u)) * 0.003921569f), _e362), vec4(_e362));
            }
            let _e367 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e308);
            phi_11530_ = _e367;
            phi_11531_ = true;
            break;
        }
    }
    let _e369 = phi_11529_;
    let _e371 = phi_11530_;
    let _e373 = phi_11531_;
    if !(_e373) {
        discard;
    }
    global_10 = _e371;
    global_11 = _e369;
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
