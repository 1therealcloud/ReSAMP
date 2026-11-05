.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPCKeyboard14GetKeyJustDownEthPc
.text segment byte public use32 'CODE'
_ZN11CPCKeyboard14GetKeyJustDownEthPc:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
