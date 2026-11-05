.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18CTaskComplexFacial10SetRequestEiiii
.text segment byte public use32 'CODE'
_ZN18CTaskComplexFacial10SetRequestEiiii:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 01Ch], edx
ret 010h
db 090h
.text ends
end
