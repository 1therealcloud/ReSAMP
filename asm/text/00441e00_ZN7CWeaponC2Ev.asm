.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWeaponC2Ev
.text segment byte public use32 'CODE'
_ZN7CWeaponC2Ev:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax + 014h], cl
mov byte ptr [eax + 015h], cl
mov dword ptr [eax + 018h], ecx
ret
db 090h,090h
.text ends
end
