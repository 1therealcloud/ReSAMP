.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN27CTaskSimpleBeHitWhileMoving28FinishAnimBeHitWhileMovingCBEP21CAnimBlendAssociationPv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _rand:near
extern fZero:byte
extern random:near
extern sub_5def20:near
extern sub_5e1950:near
extern unk_858628:byte
extern unk_858b58:byte
extern unk_858c4c:byte
extern unk_858c54:byte
public _sub_61FF40
public loc_61ff5b
public loc_61ff6f
public loc_61ff7c
public loc_61ff9c
public loc_61ffaa
public loc_61ffd2
public loc_61ffe3
public loc_61fff3
public loc_61fffa
public loc_620001
public loc_620011
public loc_620018
public loc_62001d
public loc_620073
public loc_62008c
public loc_6200bb
public loc_6200f6
public loc_620104
public loc_62011c
public loc_62013e
public loc_620161
public loc_62018a
public loc_6201a4
public loc_6201ce
public loc_6201f6
public loc_620209
public loc_620210
public loc_620217
public loc_62021c
public loc_620240
public loc_62024c
public loc_620257
public loc_62026f
.text segment byte public use32 'CODE'
_sub_61FF40:
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 0Ch]
cmp eax, 4
push esi
push edi
mov edi, dword ptr [esp + 014h]
je short loc_61ff5b
cmp eax, 2
jne near ptr loc_6201ce
loc_61ff5b:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_61ff6f
call near ptr _rand
test al, 1
jne short loc_61ff7c
loc_61ff6f:
call near ptr _rand
test al, 7
jne near ptr loc_6201ce
loc_61ff7c:
mov eax, dword ptr [ebp + 010h]
dec eax
je near ptr loc_620018
dec eax
je short loc_620001
dec eax
je short loc_61fffa
cmp dword ptr [ebp + 0Ch], 2
jne short loc_61ff9c
mov ebx, 014h
jmp near ptr loc_62001d
loc_61ff9c:
call near ptr _rand
test al, 1
je short loc_61ffe3
mov esi, 025h
loc_61ffaa:
mov edx, dword ptr [edi + 018h]
push esi
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [ebp + 014h], eax
je short loc_61ffd2
fld dword ptr [eax + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_620257
loc_61ffd2:
mov eax, dword ptr [edi + 018h]
push 041000000h
push esi
push 0
push eax
jmp near ptr loc_62024c
loc_61ffe3:
call near ptr _rand
test al, 1
je short loc_61fff3
mov esi, 020h
jmp short loc_61ffaa
loc_61fff3:
mov ebx, 013h
jmp short loc_62001d
loc_61fffa:
mov ebx, 01Bh
jmp short loc_62001d
loc_620001:
call near ptr _rand
test al, 1
je short loc_620011
mov esi, 022h
jmp short loc_61ffaa
loc_620011:
mov ebx, 01Ah
jmp short loc_62001d
loc_620018:
mov ebx, 019h
loc_62001d:
mov eax, dword ptr [edi + 0FCh]
xor esi, esi
test eax, eax
jne near ptr loc_62026f
mov ecx, edi
call near ptr sub_5e1950
mov ecx, edi
call near ptr sub_5def20
cmp ebx, 0BFh
je short loc_62008c
mov eax, dword ptr [edi + 018h]
push ebx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov esi, eax
add esp, 8
test esi, esi
je short loc_620073
push 0
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
or byte ptr [esi + 02Eh], 1
mov dword ptr [esi + 018h], 0
mov dword ptr [esi + 01Ch], 041000000h
jmp short loc_6200bb
loc_620073:
mov ecx, dword ptr [edi + 018h]
push 041000000h
push ebx
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [ebp + 014h], eax
jmp short loc_6200bb
loc_62008c:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6200bb
mov edx, dword ptr [edi + 018h]
push 06Eh
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov esi, eax
add esp, 8
test esi, esi
jne short loc_6200bb
mov eax, dword ptr [edi + 018h]
push 06Fh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov esi, eax
loc_6200bb:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_620161
test esi, esi
je near ptr loc_6201a4
mov ax, word ptr [esi + 02Ch]
db 066h,03Dh,06Eh,00h ; cmp ax, 0x6e
je short loc_62011c
db 066h,03Dh,06Fh,00h ; cmp ax, 0x6f
je short loc_62011c
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 010h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmul dword ptr ds:[unk_858c4c]
test edx, edx
loc_6200f6:
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jge short loc_620104
fadd dword ptr ds:[unk_858c54]
loc_620104:
faddp st(1), st(0)
fadd dword ptr ds:[unk_858b58]
call near ptr __ftol2
mov dword ptr [edi + 0744h], eax
jmp near ptr loc_62026f
loc_62011c:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ecx, ecx
fmul dword ptr ds:[unk_858c4c]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jge short loc_62013e
fadd dword ptr ds:[unk_858c54]
loc_62013e:
faddp st(1), st(0)
fld dword ptr [esi + 020h]
fmul dword ptr ds:[unk_858c4c]
fsubp st(1), st(0)
fadd dword ptr ds:[unk_858628]
call near ptr __ftol2
mov dword ptr [edi + 0744h], eax
jmp near ptr loc_62026f
loc_620161:
test esi, esi
je short loc_6201a4
movzx eax, word ptr [edi + 020h]
add eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor edx, edx
mov ecx, 03E8h
div ecx
test edx, edx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
jge short loc_62018a
fadd dword ptr ds:[unk_858c54]
loc_62018a:
mov edx, dword ptr [esi + 014h]
fld dword ptr [edx + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmul dword ptr ds:[unk_858c4c]
test eax, eax
faddp st(1), st(0)
jmp near ptr loc_6200f6
loc_6201a4:
movzx eax, word ptr [edi + 020h]
add eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov ecx, 03E8h
xor edx, edx
div ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea ecx, [edx + eax*1 + 03E8h]
mov dword ptr [edi + 0744h], ecx
jmp near ptr loc_62026f
loc_6201ce:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6201f6
call near ptr _rand
test al, 1
jne short loc_6201f6
push 0BB8h
push 03E8h
call near ptr random
add esp, 8
jmp short loc_62026f
loc_6201f6:
mov eax, dword ptr [ebp + 010h]
dec eax
je short loc_620217
dec eax
je short loc_620210
dec eax
je short loc_620209
mov esi, 01Ch
jmp short loc_62021c
loc_620209:
mov esi, 01Fh
jmp short loc_62021c
loc_620210:
mov esi, 01Eh
jmp short loc_62021c
loc_620217:
mov esi, 01Dh
loc_62021c:
mov ecx, dword ptr [edi + 018h]
push esi
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [ebp + 014h], eax
je short loc_620240
fld dword ptr [eax + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_620257
loc_620240:
mov edx, dword ptr [edi + 018h]
push 041000000h
push esi
push 0
push edx
loc_62024c:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [ebp + 014h], eax
add esp, 010h
loc_620257:
mov ecx, dword ptr [ebp + 014h]
push 0
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [ebp + 014h]
or byte ptr [eax + 02Eh], 1
mov eax, dword ptr [ebp + 014h]
or byte ptr [eax + 02Eh], 8
loc_62026f:
mov ecx, dword ptr [ebp + 014h]
push ebp
push offset _ZN27CTaskSimpleBeHitWhileMoving28FinishAnimBeHitWhileMovingCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
