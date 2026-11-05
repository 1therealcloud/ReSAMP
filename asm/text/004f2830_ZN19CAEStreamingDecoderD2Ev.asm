.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStreamD2Ev:near
extern _ZTV19CAEStreamingDecoder:byte
extern _ZdlPv:near
public _ZN19CAEStreamingDecoderD2Ev
public loc_4f2858
.text segment byte public use32 'CODE'
_ZN19CAEStreamingDecoderD2Ev:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
mov dword ptr [esi], offset _ZTV19CAEStreamingDecoder
je short loc_4f2858
mov ecx, edi
call near ptr _ZN13CAEDataStreamD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], 0
loc_4f2858:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
