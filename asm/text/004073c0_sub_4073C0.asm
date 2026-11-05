.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo17ms_linkedUpgradesE:byte
public _sub_4073C0
.text segment byte public use32 'CODE'
_sub_4073C0:
mov eax, offset _ZN17CVehicleModelInfo17ms_linkedUpgradesE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
