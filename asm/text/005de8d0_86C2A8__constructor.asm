.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CAEPedAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
public _86C2A8__constructor
.text segment byte public use32 'CODE'
_86C2A8__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV17CAEPedAudioEntity
mov dword ptr [eax + 0B8h], ecx
mov dword ptr [eax + 0A8h], offset _ZTV22CAETwinLoopSoundEntity
mov word ptr [eax + 0130h], cx
mov dword ptr [eax + 0148h], ecx
mov dword ptr [eax + 014Ch], ecx
mov dword ptr [eax + 094h], ecx
mov byte ptr [eax + 07Ch], cl
mov dword ptr [eax + 09Ch], ecx
mov dword ptr [eax + 0A0h], ecx
mov dword ptr [eax + 0A4h], ecx
ret
db 090h,090h,090h,090h
.text ends
end
