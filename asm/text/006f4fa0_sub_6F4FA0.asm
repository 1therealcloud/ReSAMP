.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13cTransmissionC2Ev:near
public _sub_6F4FA0
.text segment byte public use32 'CODE'
_sub_6F4FA0:
push esi
mov esi, ecx
lea ecx, [esi + 02Ch]
call near ptr _ZN13cTransmissionC2Ev
mov eax, esi
pop esi
ret
db 090h
.text ends
end
