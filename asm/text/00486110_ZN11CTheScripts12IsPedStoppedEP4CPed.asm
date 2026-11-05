.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern unk_858c58:byte
public _ZN11CTheScripts12IsPedStoppedEP4CPed
public loc_486149
public loc_48614d
public loc_4861a0
public loc_4861e2
.text segment byte public use32 'CODE'
_ZN11CTheScripts12IsPedStoppedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_48614d
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_48614d
fld dword ptr [eax + 0D4h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c58]
fcompp
fnstsw ax
test ah, 1
jne near ptr loc_4861e2
loc_486149:
mov al, 1
pop esi
ret
loc_48614d:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4861a0
mov eax, dword ptr [esi + 018h]
push 6
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_4861e2
mov ecx, dword ptr [esi + 018h]
push 7
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_4861e2
mov edx, dword ptr [esi + 018h]
push 074h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_4861e2
mov eax, dword ptr [esi + 018h]
push 076h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_4861e2
loc_4861a0:
cmp dword ptr [esi + 0534h], 4
jge short loc_4861e2
mov eax, dword ptr [esi + 046Ch]
test ah, 6
jne short loc_4861e2
test al, 1
je short loc_4861e2
fld dword ptr [esi + 04D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4861e2
fld dword ptr [esi + 04DCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_486149
loc_4861e2:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
