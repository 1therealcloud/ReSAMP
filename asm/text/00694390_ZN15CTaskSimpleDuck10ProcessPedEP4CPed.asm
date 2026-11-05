.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed:near
extern _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern sub_6939f0:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_862cd0:byte
public _ZN15CTaskSimpleDuck10ProcessPedEP4CPed
public loc_6943eb
public loc_694412
public loc_694422
public loc_694444
public loc_694454
public loc_694471
public loc_694481
public loc_6944c1
public loc_6944ea
public loc_69450e
public loc_694526
public loc_694591
public loc_6945a8
public loc_6945c3
public loc_6945cb
public loc_6945d5
public loc_6945de
public loc_6945fc
public loc_694605
public loc_694618
public loc_69461f
public loc_694629
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck10ProcessPedEP4CPed:
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 018h]
test al, al
push edi
mov edi, dword ptr [esp + 014h]
jne near ptr loc_694605
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_694605
mov al, byte ptr [esi + 01Ah]
test al, al
je near ptr loc_694471
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov ebx, eax
test ebx, ebx
je short loc_6943eb
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 019Fh
je short loc_6943eb
xor ebx, ebx
loc_6943eb:
mov eax, dword ptr [edi + 047Ch]
push 1
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ebp, eax
test ebp, ebp
je short loc_694412
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 010h]
cmp eax, 019Fh
je short loc_694412
xor ebp, ebp
loc_694412:
cmp ebp, esi
jne short loc_694454
test ebx, ebx
je short loc_694454
push edi
mov ecx, ebx
call near ptr _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed
loc_694422:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_694444
mov ecx, dword ptr [edi + 047Ch]
push edi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
loc_694444:
or dword ptr [edi + 046Ch], 04000000h
mov byte ptr [esi + 01Ah], 0
jmp short loc_694481
loc_694454:
cmp ebx, esi
jne short loc_694422
test ebp, ebp
je short loc_694422
mov eax, dword ptr [esi]
push 0
push 1
push edi
mov ecx, esi
call dword ptr [eax + 018h]
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 4
loc_694471:
test dword ptr [edi + 046Ch], 04000000h
jne short loc_694481
mov byte ptr [esi + 018h], 1
loc_694481:
mov al, byte ptr [esi + 019h]
test al, al
jne near ptr loc_6945d5
mov al, byte ptr [esi + 01Bh]
test al, al
je near ptr loc_6945de
mov ax, word ptr [esi + 0Ch]
test ax, ax
mov byte ptr [esi + 025h], 4
jbe short loc_6944c1
mov edx, dword ptr [esi + 8]
movzx ecx, ax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
jbe short loc_6944c1
mov edx, dword ptr [esi]
push 0
push 0
push edi
mov ecx, esi
call dword ptr [edx + 018h]
loc_6944c1:
cmp word ptr [esi + 0Eh], 0
jle short loc_6944ea
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov cx, word ptr [esi + 0Ch]
sub cx, ax
mov word ptr [esi + 0Eh], cx
loc_6944ea:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne near ptr loc_6945a8
mov edx, dword ptr [edi + 018h]
push 0Ah
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_69450e
mov dword ptr [eax + 01Ch], 0C0000000h
loc_69450e:
mov cl, byte ptr [esi + 024h]
test cl, cl
mov eax, 037h
mov ebp, 08Dh
jne short loc_694526
mov eax, ebp
mov ebp, 037h
loc_694526:
push 040800000h
push eax
mov eax, dword ptr [edi + 018h]
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 010h], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov ecx, dword ptr [edi + 018h]
push ebp
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_6945cb
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6945cb
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6945cb
mov dl, byte ptr [ecx + 02Eh]
shr dl, 4
test dl, 1
je short loc_694591
mov dword ptr [ecx + 01Ch], 0C0800000h
jmp short loc_6945cb
loc_694591:
mov eax, dword ptr [edi + 018h]
push 040800000h
push 3
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
jmp short loc_6945cb
loc_6945a8:
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_862cd0]
fnstsw ax
test ah, 041h
jne short loc_6945cb
mov al, byte ptr [esi + 024h]
cmp al, 2
je short loc_6945c3
cmp al, 4
jne short loc_6945cb
loc_6945c3:
push edi
mov ecx, esi
call near ptr sub_6939f0
loc_6945cb:
cmp byte ptr [esi + 024h], 2
jne short loc_6945d5
mov byte ptr [esi + 01Bh], 0
loc_6945d5:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 4
loc_6945de:
mov al, byte ptr [esi + 025h]
mov cl, al
dec cl
test al, al
mov byte ptr [esi + 025h], cl
jne short loc_6945fc
mov edx, dword ptr [esi]
push 0
push 1
push edi
mov ecx, esi
call dword ptr [edx + 018h]
test al, al
jne short loc_69461f
loc_6945fc:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 4
loc_694605:
mov al, byte ptr [esi + 019h]
test al, al
jne short loc_694618
mov eax, dword ptr [esi]
push 0
push 1
push edi
mov ecx, esi
call dword ptr [eax + 018h]
loc_694618:
mov al, byte ptr [esi + 01Ah]
test al, al
jne short loc_694629
loc_69461f:
and dword ptr [edi + 046Ch], 0FBFFFFFFh
loc_694629:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
