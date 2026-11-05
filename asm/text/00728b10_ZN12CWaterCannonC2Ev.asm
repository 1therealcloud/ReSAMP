.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV25CAEWaterCannonAudioEntity:byte
public _ZN12CWaterCannonC2Ev
.text segment byte public use32 'CODE'
_ZN12CWaterCannonC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 033Ch], ecx
mov dword ptr [eax + 032Ch], offset _ZTV25CAEWaterCannonAudioEntity
mov byte ptr [eax + 03A8h], cl
ret
db 090h,090h,090h,090h,090h
.text ends
end
