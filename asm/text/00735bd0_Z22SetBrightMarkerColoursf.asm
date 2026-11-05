.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern color_C886A4:byte
extern pAmbient:byte
extern pDirect:byte
extern unk_c88694:byte
extern unk_c88698:byte
extern unk_c8869c:byte
extern unk_c886a8:byte
extern unk_c886ac:byte
public _Z22SetBrightMarkerColoursf
.text segment byte public use32 'CODE'
_Z22SetBrightMarkerColoursf:
mov eax, dword ptr ds:[pAmbient]
push offset color_C886A4
push eax
mov dword ptr ds:[color_C886A4], 03F19999Ah
mov dword ptr ds:[unk_c886a8], 03F19999Ah
mov dword ptr ds:[unk_c886ac], 03F19999Ah
mov dword ptr ds:[unk_c88694], 03F800000h
mov dword ptr ds:[unk_c88698], 03F800000h
mov dword ptr ds:[unk_c8869c], 03F800000h
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset unk_c88694
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
