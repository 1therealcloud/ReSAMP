.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleGoToC2EiRK7CVectorf:near
extern __vt__CTask_86F964:byte
public CTask_86F964__constructor
.text segment byte public use32 'CODE'
CTask_86F964__constructor:
mov eax, dword ptr [esp + 014h]
push esi
mov esi, ecx
push eax
lea ecx, [esp + 010h]
push ecx
push 4
mov ecx, esi
call near ptr _ZN15CTaskSimpleGoToC2EiRK7CVectorf
mov edx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTask_86F964
mov dword ptr [esi + 020h], edx
mov eax, esi
pop esi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
