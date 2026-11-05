.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
public sub_5ded10
public loc_5ded20
public loc_5ded3a
public loc_5ded47
.text segment byte public use32 'CODE'
sub_5ded10:
mov eax, dword ptr [ecx + 018h]
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 4
test eax, eax
je short loc_5ded47
loc_5ded20:
xor ecx, ecx
mov cx, word ptr [eax + 02Eh]
mov dl, cl
shr dl, 4
test dl, 1
jne short loc_5ded3a
and ecx, 0FFFEh
mov word ptr [eax + 02Eh], cx
loc_5ded3a:
push eax
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
add esp, 4
test eax, eax
jne short loc_5ded20
loc_5ded47:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
