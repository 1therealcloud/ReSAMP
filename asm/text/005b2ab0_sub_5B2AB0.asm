.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CBoundingBoxC2Ev:near
public _sub_5B2AB0
.text segment byte public use32 'CODE'
_sub_5B2AB0:
push esi
mov esi, ecx
call near ptr _ZN12CBoundingBoxC2Ev
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
