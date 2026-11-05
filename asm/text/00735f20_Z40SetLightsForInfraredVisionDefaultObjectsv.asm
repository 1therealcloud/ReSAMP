.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
extern pDirect:byte
public _Z40SetLightsForInfraredVisionDefaultObjectsv
.text segment byte public use32 'CODE'
_Z40SetLightsForInfraredVisionDefaultObjectsv:
sub esp, 010h
mov ecx, dword ptr ds:[pAmbient]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 014h], 03F800000h
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov eax, dword ptr ds:[pDirect]
lea edx, [esp + 8]
push edx
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
