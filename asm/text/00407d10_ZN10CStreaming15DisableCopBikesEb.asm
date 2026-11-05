.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _disablePoliceBikes:byte
public _ZN10CStreaming15DisableCopBikesEb
.text segment byte public use32 'CODE'
_ZN10CStreaming15DisableCopBikesEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_disablePoliceBikes], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
