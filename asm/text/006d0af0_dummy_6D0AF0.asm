.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6D0AF0
public loc_6d0aff
.text segment byte public use32 'CODE'
dummy_6D0AF0:
cmp dword ptr [ecx + 09ECh], 0C47A0000h
jne short loc_6d0aff
mov al, 1
ret
loc_6d0aff:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
