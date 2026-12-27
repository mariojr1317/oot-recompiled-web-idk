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
                            let _e153 = (_e150.x - 1i);
                            let _e157 = (_e150.y - 1i);
                            let _e159 = (_e148 + vec2<i32>(0i, 1i));
                            let _e164 = (_e148 + vec2<i32>(1i, 0i));
                            let _e169 = (_e148 + vec2<i32>(1i, 1i));
                            let _e176 = textureLoad(global_4, vec3<i32>(clamp(_e148.x, 0i, _e153), clamp(_e148.y, 0i, _e157), 0i).xy, 0i);
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e159.x, 0i, _e153), clamp(_e159.y, 0i, _e157), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e153), clamp(_e164.y, 0i, _e157), 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(clamp(_e169.x, 0i, _e153), clamp(_e169.y, 0i, _e157), 0i).xy, 0i);
                            let _e187 = (_e129 - vec2<f32>(_e148));
                            let _e205 = mix((mix(_e176, _e182, vec4(_e187.x)) + ((_e179 - _e176) * _e187.y)), (mix(_e185, _e179, vec4((1f - _e187.x))) + ((_e182 - _e185) * (1f - _e187.y))), vec4(step(1f, (_e187.x + _e187.y))));
                            let _e206 = vec4((_e144 == 0u));
                            phi_3923_ = select(_e205, _e140, _e206);
                            phi_3925_ = select(_e142, _e205, _e206);
                            phi_3927_ = (_e144 + 1u);
                        }
                    }
                    if !(_e131) {
                        let _e377 = local_2;
                        phi_6579_ = _e377;
                    } else {
                        let _e214 = local;
                        let _e216 = local_1;
                        phi_6579_ = mix(_e214, _e216, vec4(fract(f32())));
                    }
                    let _e219 = phi_6579_;
                    phi_6594_ = _e219;
                    if ((_e108 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e219.x, _e219.y, _e219.z, select(0f, 1f, ((i32((round((_e219.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e236 = phi_6594_;
                    phi_6595_ = _e236;
                    break;
                }
            }
            let _e238 = phi_6595_;
            let _e242 = global.member[_e70].member;
            let _e246 = global.member[_e70].member_3;
            let _e248 = _e246.xyz;
            let _e251 = fma((_e242.xyz - _e248), _e238.xyz, _e248);
            let _e254 = fma(_e242.w, _e238.w, 0f);
            let _e256 = fma(2.0078433f, step(_e254, -0.50392157f), _e254);
            let _e258 = fma(-2.0078433f, step(1.5039216f, _e256), _e256);
            let _e261 = fma(2.0078433f, step(_e251.x, -0.50392157f), _e251.x);
            let _e266 = fma(2.0078433f, step(_e251.y, -0.50392157f), _e251.y);
            let _e271 = fma(2.0078433f, step(_e251.z, -0.50392157f), _e251.z);
            let _e276 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e261), _e261), fma(-2.0078433f, step(1.5039216f, _e266), _e266), fma(-2.0078433f, step(1.5039216f, _e271), _e271), _e258).xyz);
            let _e277 = fma(0f, 0f, _e258);
            let _e280 = fma(2.0078433f, step(_e276.x, -0.50392157f), _e276.x);
            let _e286 = fma(2.0078433f, step(_e276.y, -0.50392157f), _e276.y);
            let _e292 = fma(2.0078433f, step(_e276.z, -0.50392157f), _e276.z);
            let _e297 = fma(2.0078433f, step(_e277, -0.50392157f), _e277);
            let _e301 = clamp(fma(-2.0078433f, step(1.5039216f, _e297), _e297), 0f, 1f);
            let _e305 = global.member[_e70].member_4;
            let _e316 = ((((_e305.xyz * _e61.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e280), _e280), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e286), _e286), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e292), _e292), 0f, 1f), _e297).xyz * (1f - _e61.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e320 = vec4<f32>(_e316.x, _e316.y, _e316.z, _e301);
            let _e330 = vec4<f32>(_e320.x, _e320.y, _e320.z, 0f);
            let _e334 = global_3.member[_e62].member_4;
            phi_11528_ = _e330;
            if (_e334 > 0u) {
                let _e355 = (f32(((_e334 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e330, vec4<f32>((f32(((_e334 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e334 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e334 >> u32(8u)) & 255u)) * 0.003921569f), _e355), vec4(_e355));
            }
            let _e360 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e301);
            phi_11530_ = _e360;
            phi_11531_ = true;
            break;
        }
    }
    let _e362 = phi_11529_;
    let _e364 = phi_11530_;
    let _e366 = phi_11531_;
    if !(_e366) {
        discard;
    }
    global_10 = _e364;
    global_11 = _e362;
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
