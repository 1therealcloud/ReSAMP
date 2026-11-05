.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c
public loc_5982d0
public loc_5982dc
public loc_5982e2
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c:
mov edx, dword ptr [ecx + 042A4h]
push esi
xor eax, eax
test edx, edx
jle short loc_5982dc
mov esi, dword ptr [esp + 8]
mov esi, dword ptr [esi + 8]
add ecx, 042A8h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5982d0:
cmp dword ptr [ecx], esi
je short loc_5982e2
inc eax
add ecx, 4
cmp eax, edx
jl short loc_5982d0
loc_5982dc:
xor al, al
pop esi
ret 4
loc_5982e2:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
