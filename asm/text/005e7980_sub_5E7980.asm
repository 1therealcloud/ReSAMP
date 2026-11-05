.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E7980
public loc_5e79a4
public loc_5e79aa
.text segment byte public use32 'CODE'
_sub_5E7980:
mov eax, dword ptr [ecx + 0530h]
mov edx, 1
cmp eax, edx
je short loc_5e79aa
cmp eax, 015h
je short loc_5e79aa
cmp eax, 9
je short loc_5e79aa
cmp eax, 016h
jne short loc_5e79a4
mov dword ptr [ecx + 0530h], edx
loc_5e79a4:
mov dword ptr [ecx + 0534h], edx
loc_5e79aa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
