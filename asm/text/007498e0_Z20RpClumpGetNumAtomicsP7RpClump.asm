.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z20RpClumpGetNumAtomicsP7RpClump
public loc_7498f1
public loc_7498ff
.text segment byte public use32 'CODE'
_Z20RpClumpGetNumAtomicsP7RpClump:
mov ecx, dword ptr [esp + 4]
xor eax, eax
push esi
lea edx, [ecx + 8]
mov ecx, dword ptr [ecx + 8]
cmp ecx, edx
je short loc_7498ff
loc_7498f1:
lea esi, [ecx - 040h]
inc eax
test esi, esi
je short loc_7498ff
mov ecx, dword ptr [ecx]
cmp ecx, edx
jne short loc_7498f1
loc_7498ff:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
