.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23ShiftTargetLeftJustDownEv
public loc_54085d
public loc_540871
.text segment byte public use32 'CODE'
_ZN4CPad23ShiftTargetLeftJustDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_54085d
xor al, al
ret
loc_54085d:
cmp word ptr [ecx + 0Ah], 0
je short loc_540871
cmp word ptr [ecx + 03Ah], 0
jne short loc_540871
mov eax, 1
ret
loc_540871:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
