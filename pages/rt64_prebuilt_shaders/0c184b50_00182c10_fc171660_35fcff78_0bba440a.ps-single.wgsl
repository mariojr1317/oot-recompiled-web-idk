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

    let _e56 = global_6;
    let _e57 = global_7;
    let _e58 = global_9;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e57);
            let _e62 = dpdy(_e57);
            let _e66 = global_3.member[_e58].member;
            if (_e56.z > 0.9980469f) {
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
                    let _e110 = ((_e57 * 1f) * vec2<f32>(_e75, _e79));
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
                            let _e147 = (vec2<i32>(1i, 1i) * _e146);
                            let _e150 = (((_e144 % _e147) + _e147) % _e147);
                            let _e152 = (_e147 - vec2<i32>(1i, 1i));
                            let _e157 = (_e146.x - 1i);
                            let _e160 = (_e144 + vec2<i32>(0i, 1i));
                            let _e163 = (((_e160 % _e147) + _e147) % _e147);
                            let _e170 = (_e144 + vec2<i32>(1i, 0i));
                            let _e173 = (((_e170 % _e147) + _e147) % _e147);
                            let _e180 = (_e144 + vec2<i32>(1i, 1i));
                            let _e183 = (((_e180 % _e147) + _e147) % _e147);
                            let _e192 = textureLoad(global_4, vec3<i32>(clamp(_e144.x, 0i, _e157), select((_e152 - _e150), _e150, (_e150 < _e146)).y, 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(clamp(_e160.x, 0i, _e157), select((_e152 - _e163), _e163, (_e163 < _e146)).y, 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(clamp(_e170.x, 0i, _e157), select((_e152 - _e173), _e173, (_e173 < _e146)).y, 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(clamp(_e180.x, 0i, _e157), select((_e152 - _e183), _e183, (_e183 < _e146)).y, 0i).xy, 0i);
                            let _e203 = (_e125 - vec2<f32>(_e144));
                            let _e221 = mix((mix(_e192, _e198, vec4(_e203.x)) + ((_e195 - _e192) * _e203.y)), (mix(_e201, _e195, vec4((1f - _e203.x))) + ((_e198 - _e201) * (1f - _e203.y))), vec4(step(1f, (_e203.x + _e203.y))));
                            let _e222 = vec4((_e140 == 0u));
                            phi_3923_ = select(_e221, _e136, _e222);
                            phi_3925_ = select(_e138, _e221, _e222);
                            phi_3927_ = (_e140 + 1u);
                        }
                    }
                    if !(_e127) {
                        let _e374 = local_2;
                        phi_6579_ = _e374;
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
            let _e262 = global.member[_e66].member_3;
            let _e267 = global.member[_e66].member_1[0i];
            let _e268 = _e254.xyz;
            let _e269 = _e258.xyz;
            let _e272 = fma((_e268 - _e269), vec3(_e267), _e268);
            let _e275 = fma(_e254.w, _e258.w, 0f);
            let _e277 = fma(2.0078433f, step(_e275, -0.50392157f), _e275);
            let _e279 = fma(-2.0078433f, step(1.5039216f, _e277), _e277);
            let _e282 = fma(2.0078433f, step(_e272.x, -1.0039216f), _e272.x);
            let _e287 = fma(2.0078433f, step(_e272.y, -1.0039216f), _e272.y);
            let _e292 = fma(2.0078433f, step(_e272.z, -1.0039216f), _e272.z);
            let _e296 = _e262.xyz;
            let _e299 = fma((_e269 - _e296), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e282), _e282), fma(-2.0078433f, step(1.0039216f, _e287), _e287), fma(-2.0078433f, step(1.0039216f, _e292), _e292), _e279).xyz, _e296);
            let _e300 = fma(0f, 0f, _e279);
            let _e303 = fma(2.0078433f, step(_e299.x, -0.50392157f), _e299.x);
            let _e309 = fma(2.0078433f, step(_e299.y, -0.50392157f), _e299.y);
            let _e315 = fma(2.0078433f, step(_e299.z, -0.50392157f), _e299.z);
            let _e320 = fma(2.0078433f, step(_e300, -0.50392157f), _e300);
            let _e323 = clamp(fma(-2.0078433f, step(1.5039216f, _e320), _e320), 0f, 1f);
            let _e324 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e309), _e309), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e315), _e315), 0f, 1f), _e323);
            let _e329 = vec4<f32>(_e324.x, _e324.y, _e324.z, _e323);
            let _e333 = global_3.member[_e58].member_4;
            phi_11533_ = _e329;
            if (_e333 > 0u) {
                let _e354 = (f32(((_e333 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e329, vec4<f32>((f32(((_e333 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e333 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e333 >> u32(8u)) & 255u)) * 0.003921569f), _e354), vec4(_e354));
            }
            let _e359 = phi_11533_;
            phi_11534_ = _e359;
            phi_11535_ = true;
            break;
        }
    }
    let _e361 = phi_11534_;
    let _e363 = phi_11535_;
    if !(_e363) {
        discard;
    }
    global_10 = _e361;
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
