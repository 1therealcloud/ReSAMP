.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad21ChangeStationUpJustUpEv
public loc_5405bd
public loc_5405d1
.text segment byte public use32 'CODE'
_ZN4CPad21ChangeStationUpJustUpEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_5405bd
xor al, al
ret
loc_5405bd:
cmp word ptr [ecx + 010h], 0
jne short loc_5405d1
cmp word ptr [ecx + 040h], 0
je short loc_5405d1
mov eax, 1
ret
loc_5405d1:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
