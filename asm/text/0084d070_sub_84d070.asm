.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbd58:byte
extern unk_8cbd5c:byte
extern unk_b6ba6c:byte
public sub_84d070
.text segment byte public use32 'CODE'
sub_84d070:
fld dword ptr ds:[unk_8cbd5c]
fsub dword ptr ds:[unk_8cbd58]
fstp dword ptr ds:[unk_b6ba6c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
