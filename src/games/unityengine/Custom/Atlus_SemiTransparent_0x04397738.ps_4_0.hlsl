#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);
SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0) {
  float4 cb0[1];
}

void main(
    float4 v0 : SV_POSITION0,
    float4 v1 : COLOR0,
    float2 v2 : TEXCOORD1,
    out float4 o0 : SV_Target0) {
  float4 r0, r1;

  r0.xyzw = t0.Sample(s0_s, v2.xy).xyzw;
  r0.xyzw = v1.xyzw * r0.xyzw;
  r0.xyz = float3(1.10000002, 1.10000002, 1.10000002) * r0.xyz;
  o0.w = 1.25 * r0.w;
  r0.w = min(1.0, cb0[0].y);
  r0.xyz = r0.xyz * r0.www;
  if (RENODX_TONE_MAP_TYPE == 0.f) {
    r0.xyz = saturate(r0.xyz);
  }
  if (cb0[0].z != 0.0) {
    float compression_scale = 1.f;
    float max_channel_scale = 1.f;
    if (RENODX_TONE_MAP_TYPE != 0.f) {
      r0.xyz = renodx::color::srgb::DecodeSafe(r0.xyz);
      GamutCompression(r0.xyz, compression_scale);
      NeutwoMaxCh(r0.xyz, max_channel_scale);
      r0.xyz = renodx::color::srgb::EncodeSafe(r0.xyz);
    }
    r1.xyz = float3(-0.5, -0.5, -0.5) + r0.xyz;
    r1.xyz = -cb0[0].zzz * r1.xyz;
    r1.xyz = float3(1.44269502, 1.44269502, 1.44269502) * r1.xyz;
    r1.xyz = exp2(r1.xyz);
    r1.xyz = float3(1.0, 1.0, 1.0) + r1.xyz;
    r1.xyz = float3(1.0, 1.0, 1.0) / r1.xyz;
    if (RENODX_TONE_MAP_TYPE != 0.f) {
      r1.xyz = renodx::color::srgb::DecodeSafe(r1.xyz);
      NeutwoMaxChInverse(r1.xyz, max_channel_scale);
      GamutDecompression(r1.xyz, compression_scale);
      r1.xyz = renodx::color::srgb::EncodeSafe(r1.xyz);
    }
    r0.xyz = r1.xyz;
  }
  r0.xyz = renodx::color::srgb::DecodeSafe(r0.xyz);
  if (CUSTOM_COUNT_OLD_2 == CUSTOM_COUNT_NEW_2) {
    r0.xyz = GradeAndDisplayMap(r0.xyz);
  }
  if (CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW) {
    r0.xyz = PostToneMapScale(r0.xyz, true);
  } else {
    r0.xyz = renodx::color::srgb::EncodeSafe(r0.xyz);
  }
  o0.xyz = r0.xyz;
  return;
}
