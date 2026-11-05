.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTask_86EAAC:byte
extern _eh_handler_6405b0:near
public CTask_86E720__m24
public loc_6405e1
public loc_64061a
public loc_64061c
.text segment byte public use32 'CODE'
CTask_86E720__m24:
push -1
push offset _eh_handler_6405b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
jl short loc_6405e1
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], 1
loc_6405e1:
push 050h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_64061a
mov edx, dword ptr [esi + 0Ch]
push 0
push 0
push 0
push 1
push edx
mov ecx, edi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov dword ptr [edi], offset __vt__CTask_86EAAC
mov eax, edi
jmp short loc_64061c
loc_64061a:
xor eax, eax
loc_64061c:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 024h], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
