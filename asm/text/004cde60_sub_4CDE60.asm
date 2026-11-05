.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_aae948:byte
public _sub_4CDE60
.text segment byte public use32 'CODE'
_sub_4CDE60:
mov dword ptr ds:[unk_aae948], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
