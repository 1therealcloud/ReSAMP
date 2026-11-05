.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72EAF0
.text segment byte public use32 'CODE'
_sub_72EAF0:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + 4], 1
mov dx, word ptr [ecx + 044h]
mov word ptr [eax + 6], dx
mov eax, dword ptr [eax]
mov edx, dword ptr [ecx + 040h]
add eax, 010h
add edx, eax
mov dword ptr [ecx + 040h], edx
ret 4
.text ends
end
