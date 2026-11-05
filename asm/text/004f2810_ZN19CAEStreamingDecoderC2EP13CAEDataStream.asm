.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream10InitialiseEv:near
extern _ZTV19CAEStreamingDecoder:byte
public _ZN19CAEStreamingDecoderC2EP13CAEDataStream
public loc_4f2829
.text segment byte public use32 'CODE'
_ZN19CAEStreamingDecoderC2EP13CAEDataStream:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], offset _ZTV19CAEStreamingDecoder
mov dword ptr [esi + 4], ecx
je short loc_4f2829
call near ptr _ZN13CAEDataStream10InitialiseEv
loc_4f2829:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
