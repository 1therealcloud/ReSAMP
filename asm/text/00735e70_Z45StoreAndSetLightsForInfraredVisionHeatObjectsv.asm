.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern color_C886A4:byte
extern pAmbient:byte
extern pDirect:byte
extern unk_8d50bc:byte
extern unk_c8865c:byte
extern unk_c88660:byte
extern unk_c88664:byte
extern unk_c88668:byte
extern unk_c8866c:byte
extern unk_c88670:byte
extern unk_c88674:byte
extern unk_c88678:byte
extern unk_c88694:byte
extern unk_c88698:byte
extern unk_c8869c:byte
extern unk_c886a0:byte
extern unk_c886a8:byte
extern unk_c886ac:byte
extern unk_c886b0:byte
public _Z45StoreAndSetLightsForInfraredVisionHeatObjectsv
.text segment byte public use32 'CODE'
_Z45StoreAndSetLightsForInfraredVisionHeatObjectsv:
mov edx, dword ptr ds:[unk_c886ac]
mov eax, dword ptr ds:[color_C886A4]
mov ecx, dword ptr ds:[unk_c886a8]
mov dword ptr ds:[unk_c88674], edx
mov edx, dword ptr ds:[unk_c88698]
mov dword ptr ds:[unk_c8866c], eax
mov eax, dword ptr ds:[unk_c886b0]
mov dword ptr ds:[unk_c88670], ecx
mov ecx, dword ptr ds:[unk_c88694]
mov dword ptr ds:[unk_c88660], edx
mov edx, dword ptr ds:[pAmbient]
mov dword ptr ds:[unk_c88678], eax
mov eax, dword ptr ds:[unk_c8869c]
mov dword ptr ds:[unk_c8865c], ecx
mov ecx, dword ptr ds:[unk_c886a0]
push offset unk_8d50bc
push edx
mov dword ptr ds:[unk_c88664], eax
mov dword ptr ds:[unk_c88668], ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov eax, dword ptr ds:[pDirect]
push offset unk_8d50bc
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h
.text ends
end
