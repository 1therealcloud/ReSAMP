.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4E3F50
public loc_4e3f5d
.text segment byte public use32 'CODE'
dummy_4E3F50:
mov al, byte ptr [ecx + 090h]
test al, al
jne short loc_4e3f5d
xor al, al
ret
loc_4e3f5d:
mov al, byte ptr [ecx + 098h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
