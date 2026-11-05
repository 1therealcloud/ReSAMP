.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_694c70:near
extern sub_61e040:near
public CTaskComplexSeekEntityAiming__m28
public loc_694c9c
public loc_694c9f
public loc_694caf
public loc_694cb2
public loc_694d5f
public loc_694d61
public loc_694d7f
public loc_694d9d
public loc_694dbf
public loc_694ddf
public loc_694e02
.text segment byte public use32 'CODE'
CTaskComplexSeekEntityAiming__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_694c70
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_694c9c
add ecx, 030h
jmp short loc_694c9f
loc_694c9c:
lea ecx, [eax + 4]
loc_694c9f:
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_694caf
add eax, 030h
jmp short loc_694cb2
loc_694caf:
lea eax, [ebx + 4]
loc_694cb2:
fld dword ptr [eax]
push 0
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
mov eax, dword ptr [ebx + 047Ch]
fsub dword ptr [ecx + 4]
lea ecx, [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [edi + 8]
mov esi, eax
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
je near ptr loc_694dbf
cmp eax, 038Bh
jne near ptr loc_694e02
fld dword ptr [edi + 014h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_694d9d
test esi, esi
jne short loc_694d7f
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], esi
je short loc_694d5f
push esi
push 1
push 1
sub esp, 0Ch
mov edx, esi
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [edi + 0Ch]
push ecx
mov ecx, eax
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 030h], esi
call near ptr _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
jmp short loc_694d61
loc_694d5f:
xor eax, eax
loc_694d61:
mov ecx, dword ptr [ebx + 047Ch]
push 0
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
jmp near ptr loc_694e02
loc_694d7f:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_694e02
mov eax, dword ptr [edi + 0Ch]
push 1
push eax
push ebx
mov ecx, esi
call near ptr sub_61e040
jmp short loc_694e02
loc_694d9d:
test esi, esi
je short loc_694e02
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_694e02
mov eax, dword ptr [edi + 0Ch]
push 6
push eax
push ebx
mov ecx, esi
call near ptr sub_61e040
jmp short loc_694e02
loc_694dbf:
test esi, esi
je short loc_694ddf
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_694ddf
mov eax, dword ptr [edi + 0Ch]
push 1
push eax
push ebx
mov ecx, esi
call near ptr sub_61e040
loc_694ddf:
fld dword ptr [edi + 010h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fcompp
fnstsw ax
fstp st(0)
test ah, 1
jne short loc_694e02
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push ebx
call dword ptr [edx + 018h]
loc_694e02:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
