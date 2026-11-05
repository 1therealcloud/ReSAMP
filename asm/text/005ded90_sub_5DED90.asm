.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DED90
public loc_5dedaf
.text segment byte public use32 'CODE'
_sub_5DED90:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 032h
je short loc_5dedaf
cmp eax, 03Ah
je short loc_5dedaf
test dword ptr [ecx + 046Ch], 04000000h
jne short loc_5dedaf
mov al, 1
ret
loc_5dedaf:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
