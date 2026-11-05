.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4StopEv:near
public _ZN10FxSystem_c4KillEv
.text segment byte public use32 'CODE'
_ZN10FxSystem_c4KillEv:
push esi
mov esi, ecx
call near ptr _ZN10FxSystem_c4StopEv
mov byte ptr [esi + 051h], 2
pop esi
ret
db 090h,090h
.text ends
end
