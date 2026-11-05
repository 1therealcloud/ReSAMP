.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba67cc:byte
public _ZN13CLocalisation6MetricEv
.text segment byte public use32 'CODE'
_ZN13CLocalisation6MetricEv:
mov al, byte ptr ds:[unk_ba67cc]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
