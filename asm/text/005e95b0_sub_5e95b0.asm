.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5e95b0
public loc_5e95c6
.text segment byte public use32 'CODE'
sub_5e95b0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
mov dword ptr [esi], 0
je short loc_5e95c6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5e95c6:
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
