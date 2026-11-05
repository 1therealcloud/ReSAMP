.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b5186
.text segment byte public use32 'CODE'
sub_7b5186:
mov eax, ecx
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
ret
.text ends
end
