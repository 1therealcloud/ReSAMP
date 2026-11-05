.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CBmx16LaunchBunnyHopCBEP21CAnimBlendAssociationPv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_871514:byte
extern unk_871518:byte
extern unk_871524:byte
public _ZN4CBmx15ProcessBunnyHopEv
public loc_6c05b7
public loc_6c0654
public loc_6c067a
public loc_6c068d
public loc_6c0718
public loc_6c0724
public loc_6c0733
public loc_6c076f
public loc_6c0791
public loc_6c07d7
public loc_6c07f5
public loc_6c0804
.text segment byte public use32 'CODE'
_ZN4CBmx15ProcessBunnyHopEv:
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0460h]
xor ebx, ebx
xor esi, esi
cmp eax, ebx
je short loc_6c05b7
mov eax, dword ptr [eax + 018h]
push 0CEh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov esi, eax
loc_6c05b7:
test byte ptr [edi + 036h], 0F8h
jne near ptr loc_6c07f5
mov ecx, dword ptr [edi + 0460h]
cmp ecx, ebx
je near ptr loc_6c07f5
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6c07f5
mov ecx, dword ptr [edi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebp, eax
cmp word ptr [ebp + 8], bx
je short loc_6c0654
cmp word ptr [ebp + 038h], bx
jne short loc_6c0654
cmp word ptr [ebp + 010Eh], bx
jne short loc_6c0654
fld dword ptr [edi + 0814h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c0654
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [edi + 0640h]
fadd dword ptr [edi + 0814h]
mov edx, dword ptr [edi + 0460h]
push 041000000h
push 0CEh
fstp dword ptr [edi + 0814h]
mov eax, dword ptr [edx + 018h]
push ecx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov esi, eax
push ebx
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
and byte ptr [esi + 02Eh], 0FEh
loc_6c0654:
fld dword ptr [edi + 0814h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c067a
cmp word ptr [ebp + 010Eh], bx
je near ptr loc_6c0724
mov dword ptr [edi + 0814h], ebx
loc_6c067a:
cmp esi, ebx
je near ptr loc_6c0804
or byte ptr [esi + 02Eh], 5
mov dword ptr [esi + 01Ch], 0C1000000h
loc_6c068d:
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_6c0804
push -1
mov dword ptr [edi + 049Ch], ebx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov dword ptr [ecx + 01Ch], ebx
mov al, byte ptr [edi + 0428h]
add esp, 4
test al, 020h
jne near ptr loc_6c0804
fld dword ptr [edi + 0710h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c0718
fld dword ptr [edi + 0714h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c0718
fld dword ptr [edi + 0718h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c0718
fld dword ptr [edi + 071Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6c0804
loc_6c0718:
mov byte ptr [edi + 0834h], 1
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6c0724:
cmp esi, ebx
jne short loc_6c0733
mov dword ptr [edi + 0814h], ebx
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6c0733:
cmp word ptr [ebp + 8], bx
mov al, byte ptr [esi + 02Eh]
je short loc_6c0791
test al, 1
jne near ptr loc_6c068d
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [edi + 0814h]
fst dword ptr [edi + 0814h]
fcomp dword ptr ds:[unk_871514]
fnstsw ax
test ah, 041h
jne short loc_6c076f
mov ecx, dword ptr ds:[unk_871514]
mov dword ptr [edi + 0814h], ecx
loc_6c076f:
fld dword ptr [edi + 0814h]
push ecx
fdiv dword ptr ds:[unk_871514]
mov ecx, esi
fmul dword ptr ds:[unk_871518]
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
jmp near ptr loc_6c068d
loc_6c0791:
test al, 1
jne near ptr loc_6c068d
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[unk_871518]
fnstsw ax
test ah, 5
jp short loc_6c07d7
fld dword ptr ds:[unk_871518]
mov edx, dword ptr [esi + 014h]
fsub dword ptr [esi + 020h]
push ecx
mov ecx, esi
fdiv dword ptr ds:[unk_871518]
fld dword ptr [edx + 010h]
fsub dword ptr ds:[unk_871518]
fmulp st(1), st(0)
fadd dword ptr ds:[unk_871518]
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_6c07d7:
mov eax, dword ptr ds:[unk_871524]
or byte ptr [esi + 02Eh], 1
push edi
push offset _ZN4CBmx16LaunchBunnyHopCBEP21CAnimBlendAssociationPv
mov ecx, esi
mov dword ptr [esi + 024h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
jmp near ptr loc_6c068d
loc_6c07f5:
cmp esi, ebx
je short loc_6c0804
or byte ptr [esi + 02Eh], 5
mov dword ptr [esi + 01Ch], 0C1000000h
loc_6c0804:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
