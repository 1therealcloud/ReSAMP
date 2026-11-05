.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _rand:near
extern dummy_620480:near
extern fZero:byte
extern random:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858f34:byte
public CTask_86D820__m1C
public loc_6204a0
public loc_6204cc
public loc_6204db
public loc_6204de
public loc_62051c
public loc_620520
public loc_620545
public loc_62054c
public loc_6205a1
public loc_62060e
public loc_620625
public loc_620633
.text segment byte public use32 'CODE'
CTask_86D820__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 019h]
test al, al
je short loc_6204a0
mov al, 1
pop esi
ret 4
loc_6204a0:
mov eax, dword ptr [esi + 8]
test eax, eax
push ebx
mov ebx, dword ptr [esp + 0Ch]
push edi
je short loc_620520
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_620520
mov al, byte ptr [esi + 018h]
test al, al
jne short loc_620520
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_6204cc
lea edi, [ebx + 4]
loc_6204cc:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_6204db
lea eax, [edx + 030h]
jmp short loc_6204de
loc_6204db:
add eax, 4
loc_6204de:
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fmul dword ptr [ecx + 018h]
fld st(1)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_62051c
fxch st(1)
fchs
fxch st(1)
fpatan
fstp dword ptr [ebx + 055Ch]
jmp short loc_620520
loc_62051c:
fstp st(0)
fstp st(0)
loc_620520:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [esi + 010h]
cmp ecx, eax
jbe short loc_620545
sub ecx, eax
mov dword ptr [esi + 010h], ecx
jmp short loc_62054c
loc_620545:
mov dword ptr [esi + 010h], 0
loc_62054c:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jne short loc_6205a1
mov eax, dword ptr [ebx + 018h]
push 040800000h
push 015h
push ecx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset dummy_620480
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
call near ptr _rand
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_858f34]
fstp dword ptr [ecx + 024h]
jmp near ptr loc_620633
loc_6205a1:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne near ptr loc_620633
cmp word ptr [ecx + 02Ch], 015h
jne short loc_620625
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov edx, dword ptr [ebx + 018h]
push 040800000h
push 0Ah
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset dummy_620480
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [esi + 014h]
push 02EE0h
push 01F40h
mov dword ptr [esi + 010h], eax
mov edi, eax
call near ptr random
add esp, 8
cmp edi, eax
jae short loc_62060e
mov eax, edi
mov dword ptr [esi + 010h], eax
jmp short loc_620633
loc_62060e:
push 02EE0h
push 01F40h
call near ptr random
add esp, 8
mov dword ptr [esi + 010h], eax
jmp short loc_620633
loc_620625:
mov dword ptr [ecx + 01Ch], 0C0800000h
mov esi, dword ptr [esi + 0Ch]
or byte ptr [esi + 02Eh], 4
loc_620633:
push 0
push 0
push 0
push 03F800000h
push 0
push 0154h
mov ecx, ebx
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop ebx
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
