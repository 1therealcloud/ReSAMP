.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc0c:byte
extern unk_8cbc10:byte
extern unk_b6ba28:byte
public sub_84ce70
.text segment byte public use32 'CODE'
sub_84ce70:
fld dword ptr ds:[unk_8cbc10]
fsub dword ptr ds:[unk_8cbc0c]
fstp dword ptr ds:[unk_b6ba28]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
