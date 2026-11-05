.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern fOne:byte
extern unk_85b320:byte
public CTaskSimpleFall__m18
public loc_67839d
public loc_6783c2
public loc_6783c9
public loc_6783dc
public loc_678411
public loc_678435
public loc_678455
public loc_67845d
public loc_678461
public loc_67846a
public loc_678495
public loc_6784aa
.text segment byte public use32 'CODE'
CTaskSimpleFall__m18:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 018h]
push ebp
push edi
push 07Dh
push eax
mov edi, ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebp, eax
add esp, 8
test ebp, ebp
jne short loc_67839d
mov ecx, dword ptr [ebx + 018h]
push 07Ch
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ebp, eax
loc_67839d:
mov eax, dword ptr [esp + 014h]
cmp eax, 2
jne short loc_6783dc
mov edx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ebx + 018h]
push edx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov ecx, 0C47A0000h
je short loc_6783c2
mov dword ptr [eax + 01Ch], ecx
loc_6783c2:
test ebp, ebp
je short loc_6783c9
mov dword ptr [ebp + 01Ch], ecx
loc_6783c9:
mov byte ptr [edi + 8], 1
mov dword ptr [edi + 01Ch], 0
pop edi
pop ebp
mov al, 1
pop ebx
ret 0Ch
loc_6783dc:
cmp eax, 1
push esi
jne near ptr loc_6784aa
mov esi, dword ptr [esp + 01Ch]
test esi, esi
je near ptr loc_6784aa
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_678411
fld dword ptr [ebx + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_678435
loc_678411:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 042h
je short loc_678435
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
cmp eax, 047h
je short loc_678435
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 05Dh
jne short loc_6784aa
loc_678435:
mov eax, dword ptr [esi]
mov ecx, esi
mov dword ptr [esp + 014h], 0C0000000h
call dword ptr [eax + 4]
cmp eax, 042h
je short loc_678455
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 05Dh
jne short loc_67845d
loc_678455:
fld dword ptr ds:[unk_85b320]
jmp short loc_678461
loc_67845d:
fld dword ptr [esp + 014h]
loc_678461:
xor esi, esi
cmp ebp, esi
je short loc_67846a
fst dword ptr [ebp + 01Ch]
loc_67846a:
mov eax, dword ptr [edi + 014h]
cmp eax, esi
je short loc_678495
push esi
fstp dword ptr [eax + 01Ch]
mov ecx, dword ptr [edi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [edi + 014h], esi
mov dword ptr [edi + 01Ch], esi
pop esi
mov byte ptr [edi + 8], 1
pop edi
pop ebp
mov al, 1
pop ebx
ret 0Ch
loc_678495:
mov dword ptr [edi + 014h], esi
fstp st(0)
mov dword ptr [edi + 01Ch], esi
pop esi
mov byte ptr [edi + 8], 1
pop edi
pop ebp
mov al, 1
pop ebx
ret 0Ch
loc_6784aa:
pop esi
pop edi
pop ebp
xor al, al
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
