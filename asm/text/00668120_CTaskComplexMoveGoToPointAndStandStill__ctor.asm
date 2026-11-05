.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexMoveGoToPointAndStandStill:byte
extern fOne:byte
extern sub_509760:near
extern unk_858b8c:byte
public CTaskComplexMoveGoToPointAndStandStill__ctor
public loc_668184
public loc_6681a9
public loc_6681e5
public loc_66820e
public loc_66821b
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__ctor:
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov bl, byte ptr [esp + 028h]
mov cl, byte ptr [esi + 024h]
mov dl, byte ptr [esp + 024h]
mov ebp, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
and bl, 1
shl bl, 1
and cl, 0E4h
or bl, cl
and dl, 1
or bl, dl
lea edi, [esi + 010h]
push ebp
push edi
mov dword ptr [esi], offset __vt__CTaskComplexMoveGoToPointAndStandStill
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 024h], bl
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_668184
fld dword ptr [esi + 01Ch]
fcomp st(0)
fnstsw ax
test ah, 044h
jp short loc_668184
fld dword ptr [esi + 020h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 044h
jnp short loc_6681a9
loc_668184:
mov eax, dword ptr [ebp]
mov dword ptr [edi], eax
mov ecx, dword ptr [ebp + 4]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 020h]
or bl, 4
mov dword ptr [edi + 8], edx
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], ecx
mov byte ptr [esi + 024h], bl
loc_6681a9:
mov al, byte ptr [esi + 024h]
test al, 2
je short loc_66821b
and al, 0FEh
mov byte ptr [esi + 024h], al
cmp dword ptr [esp + 014h], 4
jle short loc_6681e5
fld dword ptr ds:[fOne]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_66820e
fld dword ptr ds:[fOne]
pop edi
fstp dword ptr [esi + 01Ch]
mov dword ptr [esi + 020h], 0
mov eax, esi
pop esi
pop ebp
pop ebx
ret 018h
loc_6681e5:
fld dword ptr ds:[unk_858b8c]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_66820e
fld dword ptr ds:[unk_858b8c]
pop edi
fstp dword ptr [esi + 01Ch]
mov dword ptr [esi + 020h], 0
mov eax, esi
pop esi
pop ebp
pop ebx
ret 018h
loc_66820e:
fld dword ptr [esi + 01Ch]
mov dword ptr [esi + 020h], 0
fstp dword ptr [esi + 01Ch]
loc_66821b:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
