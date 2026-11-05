.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinknwEj:near
public sub_533670
public loc_533689
public loc_53368b
public loc_5336a0
.text segment byte public use32 'CODE'
sub_533670:
push esi
push 0Ch
mov esi, ecx
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_533689
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
jmp short loc_53368b
loc_533689:
xor eax, eax
loc_53368b:
mov dword ptr [eax + 8], 0
mov edx, dword ptr [esi]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5336a0
mov dword ptr [ecx + 8], eax
loc_5336a0:
mov dword ptr [esi], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
