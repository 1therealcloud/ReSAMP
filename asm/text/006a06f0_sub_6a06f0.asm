.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6a06f0
public loc_6a06fe
.text segment byte public use32 'CODE'
sub_6a06f0:
mov al, byte ptr [esp + 4]
test al, al
je short loc_6a06fe
fld dword ptr [ecx + 040h]
ret 4
loc_6a06fe:
fld dword ptr [ecx + 044h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
