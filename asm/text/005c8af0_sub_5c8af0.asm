.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5c8af0
public loc_5c8b2d
public loc_5c8b30
.text segment byte public use32 'CODE'
sub_5c8af0:
mov eax, dword ptr [ecx + 0188h]
push esi
mov esi, dword ptr [ecx + 0124h]
mov edx, 1
cmp esi, edx
jg short loc_5c8b30
mov edx, dword ptr [ecx + 011Ch]
mov esi, dword ptr [ecx + 080h]
mov ecx, dword ptr [ecx + 0128h]
dec edx
cmp esi, edx
jae short loc_5c8b2d
mov edx, dword ptr [ecx + 0Ch]
xor ecx, ecx
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
pop esi
ret
loc_5c8b2d:
mov edx, dword ptr [ecx + 048h]
loc_5c8b30:
xor ecx, ecx
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
pop esi
ret
db 090h,090h,090h
.text ends
end
