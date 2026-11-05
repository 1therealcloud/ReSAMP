.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed16SetCurrentWeaponEi:near
public sub_5e6530
.text segment byte public use32 'CODE'
sub_5e6530:
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
mov edx, dword ptr [eax + ecx*1 + 05A0h]
push 0
mov dword ptr [ecx + 070Ch], edx
call near ptr _ZN4CPed16SetCurrentWeaponEi
ret
db 090h
.text ends
end
