.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTask_86EDE0:byte
extern _eh_handler_646e50:near
public CTask_86EDE0__destructor
public loc_646e88
public loc_646e95
.text segment byte public use32 'CODE'
CTask_86EDE0__destructor:
push -1
push offset _eh_handler_646e50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86EDE0
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_646e88
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_646e88:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_646e95
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_646e95:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
