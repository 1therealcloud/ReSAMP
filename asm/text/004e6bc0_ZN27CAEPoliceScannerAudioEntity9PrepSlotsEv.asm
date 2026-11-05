.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b61d10:byte
extern unk_b61d14:byte
public _ZN27CAEPoliceScannerAudioEntity9PrepSlotsEv
public loc_4e6bd3
public loc_4e6be7
public loc_4e6bec
public loc_4e6bf5
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity9PrepSlotsEv:
mov eax, dword ptr ds:[unk_b61d10]
test eax, eax
je short loc_4e6bf5
mov ecx, offset unk_b61d14
mov edx, 5
loc_4e6bd3:
cmp word ptr [eax], 0
jl short loc_4e6be7
cmp word ptr [eax + 2], 0
jl short loc_4e6be7
mov word ptr [ecx], 0
jmp short loc_4e6bec
loc_4e6be7:
mov word ptr [ecx], 1
loc_4e6bec:
add eax, 4
add ecx, 2
dec edx
jne short loc_4e6bd3
loc_4e6bf5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
