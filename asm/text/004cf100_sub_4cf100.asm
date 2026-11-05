.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr9FreeAlignEPv:near
public sub_4cf100
public loc_4cf10b
public loc_4cf117
public loc_4cf132
.text segment byte public use32 'CODE'
sub_4cf100:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_4cf10b
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
loc_4cf10b:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4cf117
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
loc_4cf117:
mov dword ptr [ecx], 0
mov dword ptr [ecx + 4], 0
mov ecx, dword ptr [ecx + 010h]
test ecx, ecx
je short loc_4cf132
push ecx
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
pop ecx
loc_4cf132:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
