.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
public _ZN4CPed17RemoveWeaponAnimsEif
public loc_5f0260
public loc_5f028e
public loc_5f0290
public loc_5f02b6
.text segment byte public use32 'CODE'
_ZN4CPed17RemoveWeaponAnimsEif:
push ebx
push ebp
push esi
mov esi, ecx
xor bl, bl
mov ebp, 022h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f0260:
mov eax, dword ptr [esi + 018h]
push 0E0h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_5f0290
or byte ptr [eax + 02Eh], 4
mov cx, word ptr [eax + 02Eh]
shr cl, 4
test cl, 1
je short loc_5f028e
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 01Ch], ecx
jmp short loc_5f0290
loc_5f028e:
mov bl, 1
loc_5f0290:
dec ebp
jne short loc_5f0260
test bl, bl
je short loc_5f02b6
fld dword ptr [esp + 014h]
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
fchs
push ecx
fstp dword ptr [esp]
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_5f02b6:
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h
.text ends
end
