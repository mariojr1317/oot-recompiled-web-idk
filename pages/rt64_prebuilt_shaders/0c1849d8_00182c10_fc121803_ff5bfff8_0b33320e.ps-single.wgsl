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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e55 = global_6;
    let _e56 = global_7;
    let _e57 = global_8;
    let _e58 = global_9;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e56);
            let _e62 = dpdy(_e56);
            let _e66 = global_3.member[_e58].member;
            if (_e55.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e71 = global_3.member[_e58].member_2;
            let _e75 = global_1.member[_e71].member_7;
            let _e79 = global_1.member[_e71].member_8;
            let _e83 = global_1.member[_e71].member_9;
            let _e87 = global_1.member[_e71].member_10;
            let _e88 = global_3.member[_e58].member_2;
            let _e92 = global_2.member[_e88].member;
            let _e96 = global_2.member[_e88].member_1;
            let _e100 = global_2.member[_e88].member_4;
            let _e104 = global_2.member[_e88].member_6;
            switch i32(0u) {
                default: {
                    let _e110 = ((_e56 * 1f) * vec2<f32>(_e75, _e79));
                    phi_3800_ = _e110;
                    if !(((_e104 & 2u) != 0u)) {
                        phi_3800_ = (round((_e110 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e116 = phi_3800_;
                    phi_3806_ = _e116;
                    if ((_e104 & 32u) != 0u) {
                        phi_3806_ = (_e116 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e121 = phi_3806_;
                    let _e125 = fma(_e121, _e96, ((vec2<f32>(_e83, _e87) * _e92) * vec2<f32>(-0.25f, -0.25f)));
                    let _e127 = ((_e104 & 16u) != 0u);
                    if _e127 {
                        let _e128 = _e100.xy;
                        let _e130 = (_e128 / _e96);
                        let _e133 = textureSampleGrad(global_4, global_5, (_e125 / _e128), (_e61 / _e130), (_e62 / _e130));
                        phi_6595_ = _e133;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e136 = phi_3923_;
                        let _e138 = phi_3925_;
                        let _e140 = phi_3927_;
                        local = _e138;
                        local_1 = _e136;
                        local_2 = _e138;
                        if (_e140 < select(1u, 2u, _e127)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e144 = vec2<i32>(floor(_e125));
                            let _e146 = vec2<i32>(_e100.xy);
                            let _e147 = (vec2<i32>(2i, 1i) * _e146);
                            let _e150 = (((_e144 % _e147) + _e147) % _e147);
                            let _e152 = (_e147 - vec2<i32>(1i, 1i));
                            let _e158 = (_e146.y - 1i);
                            let _e160 = (_e144 + vec2<i32>(0i, 1i));
                            let _e163 = (((_e160 % _e147) + _e147) % _e147);
                            let _e170 = (_e144 + vec2<i32>(1i, 0i));
                            let _e173 = (((_e170 % _e147) + _e147) % _e147);
                            let _e180 = (_e144 + vec2<i32>(1i, 1i));
                            let _e183 = (((_e180 % _e147) + _e147) % _e147);
                            let _e192 = textureLoad(global_4, vec3<i32>(select((_e152 - _e150), _e150, (_e150 < _e146)).x, clamp(_e144.y, 0i, _e158), 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(select((_e152 - _e163), _e163, (_e163 < _e146)).x, clamp(_e160.y, 0i, _e158), 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(select((_e152 - _e173), _e173, (_e173 < _e146)).x, clamp(_e170.y, 0i, _e158), 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(select((_e152 - _e183), _e183, (_e183 < _e146)).x, clamp(_e180.y, 0i, _e158), 0i).xy, 0i);
                            let _e203 = (_e125 - vec2<f32>(_e144));
                            let _e221 = mix((mix(_e192, _e198, vec4(_e203.x)) + ((_e195 - _e192) * _e203.y)), (mix(_e201, _e195, vec4((1f - _e203.x))) + ((_e198 - _e201) * (1f - _e203.y))), vec4(step(1f, (_e203.x + _e203.y))));
                            let _e222 = vec4((_e140 == 0u));
                            phi_3923_ = select(_e221, _e136, _e222);
                            phi_3925_ = select(_e138, _e221, _e222);
                            phi_3927_ = (_e140 + 1u);
                        }
                    }
                    if !(_e127) {
                        let _e367 = local_2;
                        phi_6579_ = _e367;
                    } else {
                        let _e230 = local;
                        let _e232 = local_1;
                        phi_6579_ = mix(_e230, _e232, vec4(fract(f32())));
                    }
                    let _e235 = phi_6579_;
                    phi_6594_ = _e235;
                    if ((_e104 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e235.x, _e235.y, _e235.z, select(0f, 1f, ((i32((round((_e235.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e252 = phi_6594_;
                    phi_6595_ = _e252;
                    break;
                }
            }
            let _e254 = phi_6595_;
            let _e258 = global.member[_e66].member;
            let _e263 = global.member[_e66].member_1[0i];
            let _e266 = fma(_e254.xyz, _e57.xyz, vec3<f32>(0f, 0f, 0f));
            let _e269 = fma(_e254.w, _e57.w, 0f);
            let _e271 = fma(2.0078433f, step(_e269, -0.50392157f), _e269);
            let _e273 = fma(-2.0078433f, step(1.5039216f, _e271), _e271);
            let _e276 = fma(2.0078433f, step(_e266.x, -0.50392157f), _e266.x);
            let _e281 = fma(2.0078433f, step(_e266.y, -0.50392157f), _e266.y);
            let _e286 = fma(2.0078433f, step(_e266.z, -0.50392157f), _e266.z);
            let _e292 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e276), _e276), fma(-2.0078433f, step(1.5039216f, _e281), _e281), fma(-2.0078433f, step(1.5039216f, _e286), _e286), _e273).xyz, _e258.xyz, vec3<f32>(0f, 0f, 0f));
            let _e293 = fma(_e254.w, _e263, _e273);
            let _e296 = fma(2.0078433f, step(_e292.x, -0.50392157f), _e292.x);
            let _e302 = fma(2.0078433f, step(_e292.y, -0.50392157f), _e292.y);
            let _e308 = fma(2.0078433f, step(_e292.z, -0.50392157f), _e292.z);
            let _e313 = fma(2.0078433f, step(_e293, -0.50392157f), _e293);
            let _e316 = clamp(fma(-2.0078433f, step(1.5039216f, _e313), _e313), 0f, 1f);
            let _e317 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e296), _e296), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e302), _e302), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e308), _e308), 0f, 1f), _e316);
            let _e322 = vec4<f32>(_e317.x, _e317.y, _e317.z, _e316);
            let _e326 = global_3.member[_e58].member_4;
            phi_11533_ = _e322;
            if (_e326 > 0u) {
                let _e347 = (f32(((_e326 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e322, vec4<f32>((f32(((_e326 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e326 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e326 >> u32(8u)) & 255u)) * 0.003921569f), _e347), vec4(_e347));
            }
            let _e352 = phi_11533_;
            phi_11534_ = _e352;
            phi_11535_ = true;
            break;
        }
    }
    let _e354 = phi_11534_;
    let _e356 = phi_11535_;
    if !(_e356) {
        discard;
    }
    global_10 = _e354;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e9 = global_10;
    return _e9;
}
