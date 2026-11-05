.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
public loc_404904
.text segment byte public use32 'CODE'
?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z:
mov edx, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [ecx + 4]
mov eax, edx
sar eax, 8
mov bl, byte ptr [eax + esi*1]
pop esi
db 03Ah,0DAh ; cmp bl, dl
pop ebx
jne short loc_404904
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
ret 4
loc_404904:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
