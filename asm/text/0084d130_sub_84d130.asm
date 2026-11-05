.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf28:byte
extern unk_8cbf2c:byte
extern unk_b6ba84:byte
public sub_84d130
.text segment byte public use32 'CODE'
sub_84d130:
fld dword ptr ds:[unk_8cbf28]
fsub dword ptr ds:[unk_8cbf2c]
fstp dword ptr ds:[unk_b6ba84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
