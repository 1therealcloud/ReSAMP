.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
public _ZN5CZone17GetTranslatedNameEv
.text segment byte public use32 'CODE'
_ZN5CZone17GetTranslatedNameEv:
add ecx, 8
push ecx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
db 090h
.text ends
end
