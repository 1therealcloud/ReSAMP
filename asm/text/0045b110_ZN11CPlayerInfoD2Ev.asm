.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CPlayerPedDataD2Ev:near
public _ZN11CPlayerInfoD2Ev
.text segment byte public use32 'CODE'
_ZN11CPlayerInfoD2Ev:
add ecx, 4
jmp near ptr _ZN14CPlayerPedDataD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
