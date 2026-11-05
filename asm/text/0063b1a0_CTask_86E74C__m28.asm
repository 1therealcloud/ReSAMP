.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_63b1a0:near
extern sub_64f1e0:near
public CTask_86E74C__m28
public loc_63b1d5
public loc_63b1f3
public loc_63b24f
public loc_63b26a
public loc_63b2ac
public loc_63b2c5
.text segment byte public use32 'CODE'
CTask_86E74C__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63b1a0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
jne short loc_63b1d5
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63b1d5:
mov al, byte ptr [esi + 028h]
test al, al
je near ptr loc_63b2c5
mov al, byte ptr [esi + 029h]
test al, al
je short loc_63b1f3
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 029h], 0
loc_63b1f3:
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 024h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp edi, ecx
sbb al, al
inc al
test al, al
je near ptr loc_63b2c5
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_63b2c5
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne near ptr loc_63b2c5
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_63b24f
mov ecx, dword ptr [esi + 0Ch]
mov dl, byte ptr [ecx + 0484h]
cmp dl, byte ptr [ecx + 0488h]
jb short loc_63b26a
loc_63b24f:
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
call near ptr sub_64f1e0
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + eax*4 + 0464h]
add esp, 8
test edx, edx
jne short loc_63b2c5
loc_63b26a:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63b2ac
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push 0
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
mov byte ptr [eax + 01Ch], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63b2ac:
xor eax, eax
mov byte ptr [eax + 01Ch], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63b2c5:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
