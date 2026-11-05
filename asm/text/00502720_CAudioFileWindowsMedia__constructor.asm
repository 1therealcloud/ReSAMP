.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CAEWMADecoder@@6B@:byte
extern _ZN19CAEStreamingDecoderC2EP13CAEDataStream:near
public _CAudioFileWindowsMedia__constructor
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__constructor:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN19CAEStreamingDecoderC2EP13CAEDataStream
xor eax, eax
mov byte ptr [esi + 8], al
mov dword ptr [esi + 020020h], eax
mov dword ptr [esi], offset ??_7CAEWMADecoder@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
