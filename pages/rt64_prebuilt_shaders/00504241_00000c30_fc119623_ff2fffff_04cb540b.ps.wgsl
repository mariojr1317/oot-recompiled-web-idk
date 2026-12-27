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
    var phi_3833_: vec2<f32>;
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

    let _e63 = global_7;
    let _e64 = global_8;
    let _e65 = global_10;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e64);
            let _e69 = dpdy(_e64);
            let _e73 = global_3.member[_e65].member;
            if (_e63.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_6.member_1;
            let _e79 = _e78.yy;
            let _e81 = global_6.member_2;
            let _e82 = vec2<f32>(_e81, 0f);
            let _e83 = (floor(_e63.xy) + _e82);
            let _e87 = fma(-(floor((_e83 / _e79))), _e79, _e83);
            let _e92 = (select(_e87, (_e87 - _e79), (_e87 > (_e79 - vec2<f32>(0.015625f, 0.015625f)))) - _e82);
            let _e101 = vec2<f32>(_e68.x, _e69.y);
            let _e110 = global_3.member[_e65].member_5;
            let _e114 = global_3.member[_e65].member_6;
            let _e118 = global_3.member[_e65].member_7;
            let _e122 = global_3.member[_e65].member_8;
            let _e123 = vec2<f32>(_e118, _e122);
            phi_672_ = fma(-((vec2<f32>((_e92.x + _e81), _e92.y) % _e79)), _e101, _e64);
            if any((_e123 != vec2<f32>(0f, 0f))) {
                let _e126 = vec2<f32>(_e110, _e114);
                phi_672_ = fma(floor((((_e64 + ((_e68 + _e69) * 0.5f)) - _e126) / (_e123 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e123 == vec2<f32>(0f, 0f)))))), _e123, _e126);
            }
            let _e138 = phi_672_;
            let _e142 = global_3.member[_e65].member_2;
            let _e146 = global_1.member[_e142].member_7;
            let _e150 = global_1.member[_e142].member_8;
            let _e154 = global_1.member[_e142].member_9;
            let _e158 = global_1.member[_e142].member_10;
            let _e159 = global_3.member[_e65].member_2;
            let _e163 = global_2.member[_e159].member;
            let _e167 = global_2.member[_e159].member_1;
            let _e171 = global_2.member[_e159].member_4;
            let _e175 = global_2.member[_e159].member_6;
            let _e177 = ((_e175 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e183 = ((select(_e138, fma(-(min(_e101, vec2<f32>(0f, 0f))), _e79, _e64), vec2(_e177)) * 1f) * vec2<f32>(_e146, _e150));
                    phi_3800_ = _e183;
                    if !(_e177) {
                        phi_3800_ = (round((_e183 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e189 = phi_3800_;
                    phi_3806_ = _e189;
                    if ((_e175 & 32u) != 0u) {
                        phi_3806_ = (_e189 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e194 = phi_3806_;
                    let _e198 = fma(_e194, _e167, ((vec2<f32>(_e154, _e158) * _e163) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e198;
                    if _e177 {
                        phi_3833_ = (round((_e198 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e203 = phi_3833_;
                    let _e205 = ((_e175 & 16u) != 0u);
                    if _e205 {
                        let _e206 = _e171.xy;
                        let _e208 = (_e206 / _e167);
                        let _e211 = textureSampleGrad(global_4, global_5, (_e203 / _e206), (_e68 / _e208), (_e69 / _e208));
                        phi_6595_ = _e211;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e214 = phi_3923_;
                        let _e216 = phi_3925_;
                        let _e218 = phi_3927_;
                        local = _e216;
                        local_1 = _e214;
                        local_2 = _e216;
                        if (_e218 < select(1u, 2u, _e205)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e222 = vec2<i32>(floor(_e203));
                            let _e224 = vec2<i32>(_e171.xy);
                            let _e235 = textureLoad(global_4, vec3<i32>(clamp(_e222.x, 0i, (_e224.x - 1i)), clamp(_e222.y, 0i, (_e224.y - 1i)), 0i).xy, 0i);
                            let _e236 = vec4((_e218 == 0u));
                            phi_3923_ = select(_e235, _e214, _e236);
                            phi_3925_ = select(_e216, _e235, _e236);
                            phi_3927_ = (_e218 + 1u);
                        }
                    }
                    if !(_e205) {
                        let _e367 = local_2;
                        phi_6579_ = _e367;
                    } else {
                        let _e244 = local;
                        let _e246 = local_1;
                        phi_6579_ = mix(_e244, _e246, vec4(fract(f32())));
                    }
                    let _e249 = phi_6579_;
                    phi_6594_ = _e249;
                    if ((_e175 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e249.x, _e249.y, _e249.z, select(0f, 1f, ((i32((round((_e249.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e266 = phi_6594_;
                    phi_6595_ = _e266;
                    break;
                }
            }
            let _e268 = phi_6595_;
            let _e272 = global.member[_e73].member;
            let _e275 = fma(_e268.xyz, _e272.xyz, vec3<f32>(0f, 0f, 0f));
            let _e278 = fma(_e268.w, _e272.w, 0f);
            let _e281 = fma(2.0078433f, step(_e275.x, -0.50392157f), _e275.x);
            let _e287 = fma(2.0078433f, step(_e275.y, -0.50392157f), _e275.y);
            let _e293 = fma(2.0078433f, step(_e275.z, -0.50392157f), _e275.z);
            let _e298 = fma(2.0078433f, step(_e278, -0.50392157f), _e278);
            let _e301 = clamp(fma(-2.0078433f, step(1.5039216f, _e298), _e298), 0f, 1f);
            let _e306 = global.member[_e73].member_5[3i];
            if (_e301 < _e306) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e308 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e281), _e281), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f), _e301);
            let _e318 = vec4<f32>(_e308.x, _e308.y, _e308.z, 0.02745098f);
            let _e322 = global_3.member[_e65].member_4;
            phi_11528_ = _e318;
            if (_e322 > 0u) {
                let _e343 = (f32(((_e322 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e318, vec4<f32>((f32(((_e322 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e322 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e322 >> u32(8u)) & 255u)) * 0.003921569f), _e343), vec4(_e343));
            }
            let _e348 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e301);
            phi_11530_ = _e348;
            phi_11531_ = true;
            break;
        }
    }
    let _e350 = phi_11529_;
    let _e352 = phi_11530_;
    let _e354 = phi_11531_;
    if !(_e354) {
        discard;
    }
    global_11 = _e352;
    global_12 = _e350;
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
