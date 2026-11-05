.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2b80:byte
public __NLG_Notify1
.text segment byte public use32 'CODE'
__NLG_Notify1:
push ebx
push ecx
mov ebx, offset unk_8e2b80
db 0EBh,0Ah ; jmp 0x821974
.text ends
end
