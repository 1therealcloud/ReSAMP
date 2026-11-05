.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZNK8CVehicle22GetDooorAngleOpenRatioE6eDoors
.text segment byte public use32 'CODE'
_ZNK8CVehicle22GetDooorAngleOpenRatioE6eDoors:
fld dword ptr ds:[fZero]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
