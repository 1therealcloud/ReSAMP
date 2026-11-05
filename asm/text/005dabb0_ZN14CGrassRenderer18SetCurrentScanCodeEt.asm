.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d1330:byte
public _ZN14CGrassRenderer18SetCurrentScanCodeEt
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer18SetCurrentScanCodeEt:
mov ax, word ptr [esp + 4]
mov word ptr ds:[unk_8d1330], ax
ret
db 090h,090h,090h,090h
.text ends
end
