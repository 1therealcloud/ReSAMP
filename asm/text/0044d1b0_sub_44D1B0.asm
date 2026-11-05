.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_44D1B0
public loc_44d1c9
.text segment byte public use32 'CODE'
_sub_44D1B0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 4]
push esi
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov edx, dword ptr [eax]
test edx, edx
pop esi
je short loc_44d1c9
mov eax, dword ptr [eax + 4]
mov dword ptr [edx + 4], eax
loc_44d1c9:
dec dword ptr [ecx + 03544h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
