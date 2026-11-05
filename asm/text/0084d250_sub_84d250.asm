.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc000:byte
extern unk_8cc004:byte
extern unk_b6baa4:byte
public sub_84d250
.text segment byte public use32 'CODE'
sub_84d250:
fld dword ptr ds:[unk_8cc004]
fsub dword ptr ds:[unk_8cc000]
fstp dword ptr ds:[unk_b6baa4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
