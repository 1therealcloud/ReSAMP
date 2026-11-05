.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CMatrixLinkList4InitEi:near
extern gMatrixList:byte
public _ZN10CPlaceable15InitMatrixArrayEv
.text segment byte public use32 'CODE'
_ZN10CPlaceable15InitMatrixArrayEv:
push 0384h
mov ecx, offset gMatrixList
call near ptr _ZN15CMatrixLinkList4InitEi
ret
.text ends
end
