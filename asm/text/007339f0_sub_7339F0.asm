.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7339F0
.text segment byte public use32 'CODE'
_sub_7339F0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 010h]
push esi
mov esi, dword ptr [eax + 0Ch]
mov dword ptr [edx + 0Ch], esi
mov edx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
mov dword ptr [edx + 010h], esi
mov edx, dword ptr [ecx + 038h]
add ecx, 028h
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [edx + 0Ch], eax
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [ecx + 010h], eax
pop esi
ret 4
.text ends
end
