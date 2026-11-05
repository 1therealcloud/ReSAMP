.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo13ms_compsToUseE:byte
extern unk_8a6459:byte
public _sub_4470A0
.text segment byte public use32 'CODE'
_sub_4470A0:
mov al, byte ptr [esp + 4]
mov cl, byte ptr [esp + 8]
mov byte ptr ds:[_ZN17CVehicleModelInfo13ms_compsToUseE], al
mov byte ptr ds:[unk_8a6459], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
