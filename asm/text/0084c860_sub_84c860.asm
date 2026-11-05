.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae668:byte
extern unk_8ae66c:byte
extern unk_b613c0:byte
public sub_84c860
.text segment byte public use32 'CODE'
sub_84c860:
fld dword ptr ds:[unk_8ae66c]
fsub dword ptr ds:[unk_8ae668]
fstp dword ptr ds:[unk_b613c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
