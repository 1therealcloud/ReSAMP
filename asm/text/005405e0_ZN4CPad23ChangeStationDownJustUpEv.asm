.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23ChangeStationDownJustUpEv
public loc_5405ed
public loc_540601
.text segment byte public use32 'CODE'
_ZN4CPad23ChangeStationDownJustUpEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_5405ed
xor al, al
ret
loc_5405ed:
cmp word ptr [ecx + 012h], 0
jne short loc_540601
cmp word ptr [ecx + 042h], 0
je short loc_540601
mov eax, 1
ret
loc_540601:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
