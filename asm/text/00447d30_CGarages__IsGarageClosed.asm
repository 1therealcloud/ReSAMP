.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96c095:byte
public CGarages__IsGarageClosed
.text segment byte public use32 'CODE'
CGarages__IsGarageClosed:
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
mov cl, byte ptr [eax + unk_96c095]
test cl, cl
sete al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
