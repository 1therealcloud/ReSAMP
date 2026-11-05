.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B8C80
public loc_4b8c8e
public loc_4b8c9c
.text segment byte public use32 'CODE'
_sub_4B8C80:
mov eax, ecx
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_4b8c8e
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 8]
loc_4b8c8e:
mov eax, dword ptr [eax + 4]
test eax, eax
je short loc_4b8c9c
mov edx, dword ptr [eax]
mov ecx, eax
jmp dword ptr [edx + 8]
loc_4b8c9c:
or eax, 0FFFFFFFFh
ret
.text ends
end
