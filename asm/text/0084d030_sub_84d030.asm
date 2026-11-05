.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbca8:byte
extern unk_b6b9dc:byte
extern unk_b6ba64:byte
public sub_84d030
.text segment byte public use32 'CODE'
sub_84d030:
fld dword ptr ds:[unk_b6b9dc]
fsub dword ptr ds:[unk_8cbca8]
fstp dword ptr ds:[unk_b6ba64]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
