.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_608f00
public loc_608f0e
.text segment byte public use32 'CODE'
sub_608f00:
mov al, byte ptr [esp + 4]
test al, al
je short loc_608f0e
fld dword ptr [ecx + 04Ch]
ret 4
loc_608f0e:
fld dword ptr [ecx + 040h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
