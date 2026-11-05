.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_699DB0:near
public _sub_5F68A0
.text segment byte public use32 'CODE'
_sub_5F68A0:
push esi
mov esi, ecx
call near ptr dummy_699DB0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
