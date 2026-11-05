.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera7DestroyEv:near
extern _ZN15CRealTimeShadow7DestroyEv:near
public _ZN15CRealTimeShadowD2Ev
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadowD2Ev:
push esi
mov esi, ecx
call near ptr _ZN15CRealTimeShadow7DestroyEv
lea ecx, [esi + 014h]
call near ptr _ZN13CShadowCamera7DestroyEv
lea ecx, [esi + 8]
pop esi
jmp near ptr _ZN13CShadowCamera7DestroyEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
