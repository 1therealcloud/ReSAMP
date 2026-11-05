.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_833a20:near
public ___buffer_overrun
.text segment byte public use32 'CODE'
___buffer_overrun:
push 0
push 1
call near ptr sub_833a20
pop ecx
pop ecx
ret
db 08Bh,04Ch,024h,04h,0A1h,090h,0AFh,0C9h,00h,089h,0Dh,090h,0AFh,0C9h,00h,0C3h
.text ends
end
