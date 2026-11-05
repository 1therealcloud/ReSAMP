.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_664d40:near
extern fOne:byte
extern sub_664770:near
public CTask_86FAC8__m24
public loc_664daf
public loc_664db2
public loc_664e2a
public loc_664e35
public loc_664e4a
.text segment byte public use32 'CODE'
CTask_86FAC8__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_664d40
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je near ptr loc_664e35
mov al, byte ptr [ecx + 042Eh]
test al, 1
jne near ptr loc_664e2a
push edi
mov edi, dword ptr [esp + 024h]
or al, 1
mov byte ptr [ecx + 042Eh], al
push edi
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr sub_664770
mov edx, dword ptr [eax]
add esi, 018h
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_664daf
add eax, 030h
jmp short loc_664db2
loc_664daf:
lea eax, [edi + 4]
loc_664db2:
fld dword ptr [esi + 8]
pop edi
fsub dword ptr [eax + 8]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_664e4a
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_664e4a
push 1
push 0
push 040000000h
push 03D4CCCCDh
push esi
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_664e2a:
test ecx, ecx
je short loc_664e35
and byte ptr [ecx + 042Eh], 0FEh
loc_664e35:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_664e4a
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
push 0
push 2
push eax
call dword ptr [edx + 018h]
loc_664e4a:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h
.text ends
end
