.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba67f8:byte
public _getUserTracksMode
.text segment byte public use32 'CODE'
_getUserTracksMode:
mov al, byte ptr ds:[unk_ba67f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
