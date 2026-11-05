.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4A8F10
public loc_4a8f20
public loc_4a8f37
public loc_4a8f5e
public loc_4a8f62
.text segment byte public use32 'CODE'
_sub_4A8F10:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4a8f62
mov edx, dword ptr [esp + 8]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a8f20:
cmp edx, eax
je short loc_4a8f37
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_4a8f20
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 8
loc_4a8f37:
test eax, eax
je short loc_4a8f62
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax + 4]
test esi, esi
mov dword ptr [eax + 4], edx
mov dword ptr [edx], eax
mov dword ptr [edx + 4], esi
je short loc_4a8f5e
mov dword ptr [esi], edx
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
pop esi
mov dword ptr [ecx + 8], edx
ret 8
loc_4a8f5e:
mov dword ptr [ecx + 4], edx
pop esi
loc_4a8f62:
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 8
db 090h,090h
.text ends
end
