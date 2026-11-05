.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__UserTrackSkipButtonJustPressed
public loc_4e7f34
.text segment byte public use32 'CODE'
CPad__UserTrackSkipButtonJustPressed:
cmp word ptr [ecx + 02Eh], 0
je short loc_4e7f34
cmp word ptr [ecx + 05Eh], 0
jne short loc_4e7f34
mov eax, 1
ret
loc_4e7f34:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
