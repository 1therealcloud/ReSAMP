.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CE820
public loc_4ce832
public loc_4ce83e
.text segment byte public use32 'CODE'
_sub_4CE820:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
xor edx, edx
cmp ecx, edx
push esi
je short loc_4ce832
mov esi, dword ptr [eax]
mov dword ptr [ecx], esi
loc_4ce832:
mov ecx, dword ptr [eax]
cmp ecx, edx
je short loc_4ce83e
mov esi, dword ptr [eax + 4]
mov dword ptr [ecx + 4], esi
loc_4ce83e:
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
