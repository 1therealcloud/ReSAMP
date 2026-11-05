.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4A8F70
public loc_4a8f80
public loc_4a8f97
public loc_4a8fbd
public loc_4a8fc0
.text segment byte public use32 'CODE'
_sub_4A8F70:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4a8fc0
mov edx, dword ptr [esp + 8]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a8f80:
cmp edx, eax
je short loc_4a8f97
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_4a8f80
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 8
loc_4a8f97:
test eax, eax
je short loc_4a8fc0
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
test esi, esi
mov dword ptr [eax], edx
mov dword ptr [edx], esi
mov dword ptr [edx + 4], eax
je short loc_4a8fbd
mov dword ptr [esi + 4], edx
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
pop esi
mov dword ptr [ecx + 8], edx
ret 8
loc_4a8fbd:
mov dword ptr [ecx], edx
pop esi
loc_4a8fc0:
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 8
db 090h,090h,090h,090h
.text ends
end
