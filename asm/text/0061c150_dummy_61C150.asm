.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_61C150
public loc_61c15e
.text segment byte public use32 'CODE'
dummy_61C150:
mov al, byte ptr [esp + 4]
test al, al
je short loc_61c15e
fld dword ptr [ecx + 054h]
ret 4
loc_61c15e:
fld dword ptr [ecx + 048h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
