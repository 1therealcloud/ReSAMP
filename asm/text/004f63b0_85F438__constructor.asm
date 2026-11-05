.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV22CAETwinLoopSoundEntity:byte
public _85F438__constructor
.text segment byte public use32 'CODE'
_85F438__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV22CAETwinLoopSoundEntity
mov word ptr [eax + 088h], cx
mov dword ptr [eax + 0A0h], ecx
mov dword ptr [eax + 0A4h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
