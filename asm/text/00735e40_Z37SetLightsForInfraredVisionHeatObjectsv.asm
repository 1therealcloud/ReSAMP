.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
extern pDirect:byte
extern unk_8d50bc:byte
public _Z37SetLightsForInfraredVisionHeatObjectsv
.text segment byte public use32 'CODE'
_Z37SetLightsForInfraredVisionHeatObjectsv:
mov eax, dword ptr ds:[pAmbient]
push offset unk_8d50bc
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset unk_8d50bc
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
