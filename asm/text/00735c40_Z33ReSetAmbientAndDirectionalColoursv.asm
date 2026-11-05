.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AmbientLightColourForFrame:byte
extern DirectionalLightColourForFrame:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
extern pDirect:byte
public _Z33ReSetAmbientAndDirectionalColoursv
.text segment byte public use32 'CODE'
_Z33ReSetAmbientAndDirectionalColoursv:
mov eax, dword ptr ds:[pAmbient]
push offset AmbientLightColourForFrame
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset DirectionalLightColourForFrame
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
