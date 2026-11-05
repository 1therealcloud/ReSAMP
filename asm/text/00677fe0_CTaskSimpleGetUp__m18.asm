.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_858c4c:byte
extern unk_858c54:byte
public CTaskSimpleGetUp__m18
public loc_677ffa
public loc_67800b
public loc_678049
public loc_678064
public loc_67808d
public loc_6780a0
public loc_6780ac
public loc_6780d2
public loc_6780ed
public loc_6780fc
.text segment byte public use32 'CODE'
CTaskSimpleGetUp__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push esi
mov esi, ecx
jne short loc_67800b
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_677ffa
mov dword ptr [esi + 01Ch], 0C47A0000h
loc_677ffa:
mov eax, dword ptr [esp + 8]
and dword ptr [eax + 0478h], 0FFFFFFF7h
mov al, 1
pop esi
ret 0Ch
loc_67800b:
cmp eax, 1
push ebx
push edi
jne near ptr loc_6780fc
mov edi, dword ptr [esp + 018h]
xor bl, bl
test edi, edi
mov byte ptr [esp + 014h], bl
je near ptr loc_6780ac
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_6780a0
mov al, byte ptr [edi + 040h]
test al, al
je short loc_678049
mov al, byte ptr [edi + 0Ch]
test al, al
je short loc_678049
mov byte ptr [esp + 014h], 1
jmp short loc_6780ac
loc_678049:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [edi + 018h]
test ecx, ecx
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
jge short loc_678064
fadd dword ptr ds:[unk_858c54]
loc_678064:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
jge short loc_67808d
fadd dword ptr ds:[unk_858c54]
loc_67808d:
fmul dword ptr ds:[unk_858b3c]
fcompp
fnstsw ax
test ah, 5
jp short loc_6780ac
mov bl, 1
jmp short loc_6780ac
loc_6780a0:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 8]
cmp eax, 03Dh
jl short loc_6780fc
loc_6780ac:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_6780ed
test bl, bl
jne short loc_6780ed
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
mov byte ptr [esi + 9], 1
mov byte ptr [esi + 8], 1
loc_6780d2:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 0478h]
pop edi
and ecx, 0FFFFFFF7h
pop ebx
mov dword ptr [eax + 0478h], ecx
mov al, 1
pop esi
ret 0Ch
loc_6780ed:
mov al, byte ptr [esi + 8]
test al, al
jne short loc_6780d2
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_6780d2
loc_6780fc:
pop edi
pop ebx
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
