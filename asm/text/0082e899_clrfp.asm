.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __clrfp
.text segment byte public use32 'CODE'
__clrfp:
push ecx
db 0DDh,07Ch,024h,00h ; fnstsw word ptr [esp]
fnclex
db 0Fh,0BFh,044h,024h,00h ; movsx eax, word ptr [esp]
pop ecx
ret
.text ends
end
