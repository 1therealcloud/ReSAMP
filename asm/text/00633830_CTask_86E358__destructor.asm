.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTask_86E358:byte
extern _eh_handler_633830:near
public CTask_86E358__destructor
public loc_633865
public loc_633871
.text segment byte public use32 'CODE'
CTask_86E358__destructor:
push -1
push offset _eh_handler_633830
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 0Ch], edi
mov dword ptr [edi], offset __vt__CTask_86E358
mov dword ptr [esp + 018h], 0
lea esi, [edi + 8]
mov ebx, 4
loc_633865:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_633871
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_633871:
add esi, 4
dec ebx
jne short loc_633865
mov ecx, edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
