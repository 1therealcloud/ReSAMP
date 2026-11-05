.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9691c0:byte
public _sub_43AB90
.text segment byte public use32 'CODE'
_sub_43AB90:
cmp ecx, dword ptr ds:[unk_9691c0]
sete al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
