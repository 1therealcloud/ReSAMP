.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStreamD2Ev:near
extern _ZTV19CAEStreamingDecoder:byte
extern _ZdlPv:near
public _ZN19CAEStreamingDecoderD0Ev
public loc_4f2888
public loc_4f2898
.text segment byte public use32 'CODE'
_ZN19CAEStreamingDecoderD0Ev:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
mov dword ptr [esi], offset _ZTV19CAEStreamingDecoder
je short loc_4f2888
mov ecx, edi
call near ptr _ZN13CAEDataStreamD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], 0
loc_4f2888:
test byte ptr [esp + 0Ch], 1
je short loc_4f2898
push esi
call near ptr _ZdlPv
add esp, 4
loc_4f2898:
pop edi
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
