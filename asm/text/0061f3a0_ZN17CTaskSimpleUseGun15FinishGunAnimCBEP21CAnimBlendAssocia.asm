.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv
public loc_61f3c1
public loc_61f3d4
public loc_61f3d5
public loc_61f3e1
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
cmp word ptr [eax + 036h], 0
mov edx, dword ptr [esp + 4]
jle short loc_61f3d5
mov cx, word ptr [edx + 02Ch]
cmp cx, 0E2h
je short loc_61f3c1
cmp cx, 0E3h
jne short loc_61f3d5
loc_61f3c1:
push ebx
mov bl, byte ptr [eax + 010h]
mov cl, 4
db 03Ah,0D9h ; cmp bl, cl
jne short loc_61f3d4
cmp byte ptr [eax + 0Fh], 6
jge short loc_61f3d4
mov byte ptr [eax + 0Fh], cl
loc_61f3d4:
pop ebx
loc_61f3d5:
cmp dword ptr [eax + 02Ch], edx
jne short loc_61f3e1
mov dword ptr [eax + 02Ch], 0
loc_61f3e1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
