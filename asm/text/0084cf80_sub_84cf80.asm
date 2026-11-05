.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc88:byte
extern unk_b6b9d8:byte
extern unk_b6ba4c:byte
public sub_84cf80
.text segment byte public use32 'CODE'
sub_84cf80:
fld dword ptr ds:[unk_8cbc88]
fsub dword ptr ds:[unk_b6b9d8]
fstp dword ptr ds:[unk_b6ba4c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
