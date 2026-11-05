.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CTaskManager21GetSimplestActiveTaskEv
public loc_6819d2
public loc_6819e0
public loc_6819e7
public loc_6819f7
public loc_6819f8
.text segment byte public use32 'CODE'
_ZNK12CTaskManager21GetSimplestActiveTaskEv:
xor eax, eax
loc_6819d2:
cmp dword ptr [ecx + eax*4], 0
jne short loc_6819f8
inc eax
cmp eax, 5
jl short loc_6819d2
xor ecx, ecx
loc_6819e0:
xor eax, eax
test ecx, ecx
je short loc_6819f7
push esi
loc_6819e7:
mov eax, dword ptr [ecx]
mov esi, ecx
call dword ptr [eax + 8]
mov ecx, eax
test ecx, ecx
jne short loc_6819e7
mov eax, esi
pop esi
loc_6819f7:
ret
loc_6819f8:
mov ecx, dword ptr [ecx + eax*4]
jmp short loc_6819e0
db 090h,090h,090h
.text ends
end
