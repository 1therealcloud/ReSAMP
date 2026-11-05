.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV21CAEVehicleAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
public _ZN21CAEVehicleAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV21CAEVehicleAudioEntity
mov dword ptr [eax + 0194h], ecx
mov dword ptr [eax + 0184h], offset _ZTV22CAETwinLoopSoundEntity
mov word ptr [eax + 020Ch], cx
mov dword ptr [eax + 0224h], ecx
mov dword ptr [eax + 0228h], ecx
mov byte ptr [eax + 0A4h], cl
mov dword ptr [eax + 4], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
