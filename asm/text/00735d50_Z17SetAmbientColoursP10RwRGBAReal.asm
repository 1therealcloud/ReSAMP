.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
public _Z17SetAmbientColoursP10RwRGBAReal
.text segment byte public use32 'CODE'
_Z17SetAmbientColoursP10RwRGBAReal:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[pAmbient]
push eax
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
