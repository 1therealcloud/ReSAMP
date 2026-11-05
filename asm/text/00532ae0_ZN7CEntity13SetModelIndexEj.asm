.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CEntity13SetModelIndexEj
.text segment byte public use32 'CODE'
_ZN7CEntity13SetModelIndexEj:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 018h]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 01Ch]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
