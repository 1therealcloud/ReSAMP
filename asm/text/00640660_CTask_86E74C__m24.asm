.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTask_86EADC:byte
extern _eh_handler_640660:near
public CTask_86E74C__m24
public loc_640694
public loc_6406ab
public loc_6406f1
public loc_6406f3
.text segment byte public use32 'CODE'
CTask_86E74C__m24:
push -1
push offset _eh_handler_640660
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_640694
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_640694:
mov eax, dword ptr [esi + 010h]
test eax, eax
jl short loc_6406ab
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 028h], 1
loc_6406ab:
push edi
push 050h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_6406f1
mov eax, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push ebx
mov ebx, dword ptr [esi + 014h]
mov ecx, edi
push edx
push 0
push 0
push 0
push eax
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov dword ptr [edi + 01Ch], ebx
mov dword ptr [edi], offset __vt__CTask_86EADC
mov eax, edi
pop ebx
jmp short loc_6406f3
loc_6406f1:
xor eax, eax
loc_6406f3:
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 024h], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h
.text ends
end
