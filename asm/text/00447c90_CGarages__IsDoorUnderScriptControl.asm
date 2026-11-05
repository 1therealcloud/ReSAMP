.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96c095:byte
public CGarages__IsDoorUnderScriptControl
.text segment byte public use32 'CODE'
CGarages__IsDoorUnderScriptControl:
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
mov dl, byte ptr [eax + unk_96c095]
xor ecx, ecx
cmp dl, 5
sete cl
mov al, cl
ret
db 090h,090h,090h,090h
.text ends
end
