.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4064E0
.text segment byte public use32 'CODE'
_sub_4064E0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx + eax*4], esi
mov eax, dword ptr [ecx + 8]
inc eax
cdq
idiv dword ptr [ecx + 0Ch]
pop esi
mov dword ptr [ecx + 8], edx
ret
db 090h,090h
.text ends
end
