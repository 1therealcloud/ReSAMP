.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __fcloseall:near
extern sub_823ed6:near
extern unk_c9ac40:byte
public ___endstdio
public loc_823fa1
.text segment byte public use32 'CODE'
___endstdio:
call near ptr sub_823ed6
cmp byte ptr ds:[unk_c9ac40], 0
je short loc_823fa1
jmp near ptr __fcloseall
loc_823fa1:
ret
.text ends
end
