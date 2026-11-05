.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingDecoderC2EP13CAEDataStream:near
extern _vmt_CAudioFileQT:byte
public _CAudioFileQT__constructor
.text segment byte public use32 'CODE'
_CAudioFileQT__constructor:
push esi
push 0
mov esi, ecx
call near ptr _ZN19CAEStreamingDecoderC2EP13CAEDataStream
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset _vmt_CAudioFileQT
mov byte ptr [esi + 0Ch], 0
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0
mov dword ptr [esi + 0B4h], ecx
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
