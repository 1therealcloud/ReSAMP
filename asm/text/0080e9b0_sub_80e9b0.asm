.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80e9b0
public loc_80e9c2
public loc_80e9ca
public loc_80e9d0
public loc_80e9d3
.text segment byte public use32 'CODE'
sub_80e9b0:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx]
cmp al, 05Ch
je short loc_80e9d3
cmp al, 041h
jl short loc_80e9c2
cmp al, 05Ah
jle short loc_80e9ca
loc_80e9c2:
cmp al, 061h
jl short loc_80e9d0
cmp al, 07Ah
jg short loc_80e9d0
loc_80e9ca:
cmp byte ptr [ecx + 1], 03Ah
je short loc_80e9d3
loc_80e9d0:
xor eax, eax
ret
loc_80e9d3:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
