.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingDecoderC2EP13CAEDataStream:near
extern _ZTV14CAEWaveDecoder:byte
public _ZN14CAEWaveDecoderC2EP13CAEDataStream
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoderC2EP13CAEDataStream:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _ZN19CAEStreamingDecoderC2EP13CAEDataStream
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi], offset _ZTV14CAEWaveDecoder
mov byte ptr [esi + 8], 0
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
