.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_53E8A0
.text segment byte public use32 'CODE'
_sub_53E8A0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 8]
push esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [ecx + 020h]
add ecx, 018h
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
pop esi
ret 4
.text ends
end
