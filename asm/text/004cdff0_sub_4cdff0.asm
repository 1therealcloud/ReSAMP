.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public sub_4cdff0
public loc_4ce01a
public loc_4ce031
.text segment byte public use32 'CODE'
sub_4cdff0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4ce031
mov edx, dword ptr [ecx - 4]
test edx, edx
lea eax, [ecx - 4]
je short loc_4ce01a
mov eax, dword ptr [ecx]
push 3
call dword ptr [eax]
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
pop esi
ret
loc_4ce01a:
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
loc_4ce031:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
