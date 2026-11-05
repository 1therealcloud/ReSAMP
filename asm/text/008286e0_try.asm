.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_38:near
public __try
.text segment byte public use32 'CODE'
__try:
push offset unknown_libname_38
mov eax, dword ptr fs:[0]
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ebp
lea ebp, [esp + 010h]
sub esp, eax
push ebx
push esi
push edi
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 018h], esp
push eax
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 4], 0FFFFFFFFh
mov dword ptr [ebp - 8], eax
lea eax, [ebp - 010h]
mov dword ptr fs:[0], eax
ret
.text ends
end
