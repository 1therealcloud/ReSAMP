.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _raceCheckpoints:byte
extern unk_c7f15c:byte
extern unk_c7f168:byte
extern unk_c7f16c:byte
extern unk_c7f170:byte
extern unk_c7f18c:byte
extern unk_c7f85c:byte
public sub_722900
public loc_722910
public loc_722921
public loc_722956
public loc_722965
.text segment byte public use32 'CODE'
sub_722900:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset unk_c7f15c
jmp short loc_722910
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_722910:
cmp dword ptr [ecx], edx
je short loc_722921
add ecx, 038h
inc eax
cmp ecx, offset unk_c7f85c
jl short loc_722910
ret
loc_722921:
mov ecx, dword ptr [esp + 8]
imul eax, eax, 038h
mov edx, dword ptr [ecx]
mov dword ptr [eax + unk_c7f168], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + unk_c7f16c], edx
mov dx, word ptr [eax + _raceCheckpoints]
cmp dx, 7
jne short loc_722956
fld dword ptr [eax + unk_c7f18c]
fadd dword ptr [ecx + 8]
fstp dword ptr [eax + unk_c7f170]
ret
loc_722956:
cmp dx, 8
je short loc_722965
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + unk_c7f170], ecx
loc_722965:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
