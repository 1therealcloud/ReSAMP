.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_608f20
public loc_608f2e
.text segment byte public use32 'CODE'
sub_608f20:
mov al, byte ptr [esp + 4]
test al, al
je short loc_608f2e
fld dword ptr [ecx + 050h]
ret 4
loc_608f2e:
fld dword ptr [ecx + 044h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
