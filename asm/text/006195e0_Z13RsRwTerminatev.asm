.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwEngineStopv:near
extern _Z12RwEngineTermv:near
extern _Z13RwEngineClosev:near
public _Z13RsRwTerminatev
.text segment byte public use32 'CODE'
_Z13RsRwTerminatev:
call near ptr _Z12RwEngineStopv
call near ptr _Z13RwEngineClosev
jmp near ptr _Z12RwEngineTermv
db 090h
.text ends
end
