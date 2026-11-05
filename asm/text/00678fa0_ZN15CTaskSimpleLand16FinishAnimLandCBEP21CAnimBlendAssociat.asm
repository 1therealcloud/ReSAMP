.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CTaskSimpleLand16FinishAnimLandCBEP21CAnimBlendAssociationPv
public loc_678fb3
public loc_678fcb
public loc_678fd2
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleLand16FinishAnimLandCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_678fb3
or byte ptr [eax + 010h], 1
mov dword ptr [eax + 8], 0
loc_678fb3:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_678fd2
mov ax, word ptr [ecx + 02Ch]
db 066h,03Dh,077h,00h ; cmp ax, 0x77
je short loc_678fcb
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jne short loc_678fd2
loc_678fcb:
mov dword ptr [ecx + 01Ch], 0C2C80000h
loc_678fd2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
