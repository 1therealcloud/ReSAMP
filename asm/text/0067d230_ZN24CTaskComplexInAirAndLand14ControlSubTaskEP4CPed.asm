.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleClimb__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67d230:near
extern unk_858c24:byte
extern unk_8d2f34:byte
public _ZN24CTaskComplexInAirAndLand14ControlSubTaskEP4CPed
public loc_67d2a1
public loc_67d2a4
public loc_67d2c4
public loc_67d312
public loc_67d328
.text segment byte public use32 'CODE'
_ZN24CTaskComplexInAirAndLand14ControlSubTaskEP4CPed:
push -1
push offset _eh_handler_67d230
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 0Dh]
test al, al
mov ebx, dword ptr [edi + 8]
jne near ptr loc_67d328
test ebx, ebx
je near ptr loc_67d328
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 0F1h
jne near ptr loc_67d328
mov al, byte ptr [edi + 0Eh]
test al, al
mov esi, dword ptr [edi + 8]
jne near ptr loc_67d328
mov eax, dword ptr [esi + 038h]
test eax, eax
je near ptr loc_67d328
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov byte ptr [esp + 0Ch], 1
je short loc_67d2a1
add eax, 030h
jmp short loc_67d2a4
loc_67d2a1:
lea eax, [ecx + 4]
loc_67d2a4:
fld dword ptr [esi + 010h]
fsub dword ptr [eax + 8]
fld dword ptr ds:[unk_8d2f34]
fsub dword ptr ds:[unk_858c24]
fcompp
fnstsw ax
test ah, 041h
jne short loc_67d2c4
mov byte ptr [esp + 0Ch], 2
loc_67d2c4:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_67d312
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi + 038h]
push 0
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
add esi, 8
push ecx
mov ecx, dword ptr [esi + 0Ch]
push ecx
push esi
push edx
mov ecx, eax
call near ptr CTaskSimpleClimb__ctor
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_67d312:
pop edi
pop esi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_67d328:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov eax, ebx
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h
.text ends
end
