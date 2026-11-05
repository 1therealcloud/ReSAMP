.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDescC2Ev:near
public _sub_5D28D0
.text segment byte public use32 'CODE'
_sub_5D28D0:
push esi
mov esi, ecx
lea ecx, [esi + 8]
call near ptr _ZN15CPedClothesDescC2Ev
mov eax, esi
pop esi
ret
db 090h
.text ends
end
