.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d6084:byte
public dummy_730AC0
.text segment byte public use32 'CODE'
dummy_730AC0:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_8d6084], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
