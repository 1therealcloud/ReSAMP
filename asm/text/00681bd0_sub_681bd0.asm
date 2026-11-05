.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_681bd0
public loc_681bef
public loc_681c09
.text segment byte public use32 'CODE'
sub_681bd0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_681bef
mov ecx, eax
test ecx, ecx
je short loc_681c09
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 4], 0
pop esi
ret
loc_681bef:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_681c09
mov ecx, eax
test ecx, ecx
je short loc_681c09
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov dword ptr [esi + 8], 0
loc_681c09:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
