.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_c8a85c:byte
public _ZN14CWeaponEffects10IsLockedOnEi
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects10IsLockedOnEi:
mov eax, dword ptr [esp + 4]
imul eax, eax, 02Ch
fld dword ptr [eax + unk_c8a85c]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
