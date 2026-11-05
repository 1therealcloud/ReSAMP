.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7341c:byte
public _sub_572E50
.text segment byte public use32 'CODE'
_sub_572E50:
mov al, byte ptr ds:[unk_b7341c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
