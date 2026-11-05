.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera7DestroyEv:near
public _ZN22CRealTimeShadowManagerD2Ev
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManagerD2Ev:
push esi
mov esi, ecx
lea ecx, [esi + 04Ch]
call near ptr _ZN13CShadowCamera7DestroyEv
lea ecx, [esi + 044h]
pop esi
jmp near ptr _ZN13CShadowCamera7DestroyEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
