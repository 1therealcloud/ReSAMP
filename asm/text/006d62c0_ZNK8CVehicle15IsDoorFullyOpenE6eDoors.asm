.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle15IsDoorFullyOpenE6eDoors
.text segment byte public use32 'CODE'
_ZNK8CVehicle15IsDoorFullyOpenE6eDoors:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
