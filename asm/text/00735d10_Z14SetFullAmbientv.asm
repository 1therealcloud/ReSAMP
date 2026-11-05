.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FullLight:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
public _Z14SetFullAmbientv
.text segment byte public use32 'CODE'
_Z14SetFullAmbientv:
mov eax, dword ptr ds:[pAmbient]
push offset FullLight
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
