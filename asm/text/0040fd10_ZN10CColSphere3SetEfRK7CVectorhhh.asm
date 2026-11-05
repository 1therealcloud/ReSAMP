.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CColSphere3SetEfRK7CVectorhhh
.text segment byte public use32 'CODE'
_ZN10CColSphere3SetEfRK7CVectorhhh:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], eax
push esi
mov esi, dword ptr [edx]
mov eax, ecx
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov al, byte ptr [esp + 010h]
mov dl, byte ptr [esp + 014h]
mov byte ptr [ecx + 010h], al
mov al, byte ptr [esp + 018h]
mov byte ptr [ecx + 011h], dl
mov byte ptr [ecx + 012h], al
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
