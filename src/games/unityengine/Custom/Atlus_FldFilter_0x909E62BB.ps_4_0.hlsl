#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);
SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0) {
  float4 cb0[21];
}

void main(
    float4 v0 : SV_POSITION0,
    float4 v1 : TEXCOORD0,
    float2 in_v2_xy : TEXCOORD1,
    float in_v2_z : TEXCOORD4,
    float3 v3 : TEXCOORD3,
    float4 v4 : COLOR0,
    out float4 o0 : SV_Target0) {
  float4 v2 = 0;
  v2.xy = in_v2_xy;
  v2.z = in_v2_z;
  float4 r0, r1, r2, r3;

  r1.xyzw = float4(1.5, 1.5, 1.5, 1.5) * v4.xyzw;
  r0.xyzw = (cb0[6].x != 0.0) ? v4.xyzw : r1.xyzw;
  r1.yzw = float3(0.5, 0.5, 0.5) + cb0[9].xyz;
  r1.xyz = (cb0[19].x == 0.0) ? r1.yzw : cb0[9].xyz;
  r2.xyzw = t0.Sample(s0_s, v2.xy).xyzw;
  r1.xyz = r2.xyz * r1.xyz;
  r1.xy = cb0[19].zw * r1.xy;
  r1.z = cb0[20].x * r1.z;
  r2.xyz = cb0[19].yyy * r1.xyz;
  r0.xyzw = r2.xyzw * r0.xyzw;
  r1.x = cb0[12].x + cb0[12].y;
  r1.x = cb0[12].z + r1.x;
  r1.yzw = float3(0.5, 0.5, 0.5) + cb0[5].xyz;
  r2.xyz = r1.yzw * r0.xyz;
  r3.xyz = (r1.x == 0.0) ? r2.xyz : cb0[12].xyz;
  r0.xyz = -r0.xyz * r1.yzw + r3.xyz;
  r0.w = cb0[18].y * r0.w;
  r0.w = 0.00999999978 * r0.w;
  o0.w = saturate(cb0[18].z * r0.w);
  r0.w = cb0[13].z * v2.z;
  r0.xyz = r0.www * r0.xyz + r2.xyz;
  r1.xyz = r0.xyz * r2.xyz;
  r0.xyz = saturate((cb0[17].z == 4.0) ? r1.xyz : r0.xyz);
  r0.xyz = saturate(cb0[20].yyy * r0.xyz);
  r1.xyz = float3(-0.5, -0.5, -0.5) + r0.xyz;
  r1.xyz = -cb0[20].zzz * r1.xyz;
  r1.xyz = float3(1.44269502, 1.44269502, 1.44269502) * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r1.xyz = float3(1.0, 1.0, 1.0) + r1.xyz;
  r1.xyz = float3(1.0, 1.0, 1.0) / r1.xyz;
  o0.xyz = saturate((cb0[20].z != 0.0) ? r1.xyz : r0.xyz);
  if (CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW) {
    o0.xyz = PostToneMapScale(renodx::color::srgb::DecodeSafe(o0.xyz), true);
  }
  return;
}
