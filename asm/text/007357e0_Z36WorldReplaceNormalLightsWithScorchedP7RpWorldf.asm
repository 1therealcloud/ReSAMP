.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
extern pDirect:byte
public _Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf
.text segment byte public use32 'CODE'
_Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf:
sub esp, 010h
mov eax, dword ptr [esp + 018h]
mov ecx, eax
mov edx, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr ds:[pAmbient]
push eax
push ecx
mov dword ptr [esp + 010h], edx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov edx, dword ptr ds:[pDirect]
mov byte ptr [edx + 2], 0
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
