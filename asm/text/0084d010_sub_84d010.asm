.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc9c:byte
extern unk_8cbca0:byte
extern unk_b6ba60:byte
public sub_84d010
.text segment byte public use32 'CODE'
sub_84d010:
fld dword ptr ds:[unk_8cbca0]
fsub dword ptr ds:[unk_8cbc9c]
fstp dword ptr ds:[unk_b6ba60]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
