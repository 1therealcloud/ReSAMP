.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DirectionalLightColourForFrame:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern _Z31SetAmbientAndDirectionalColoursf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern color_C886A4:byte
extern pAmbient:byte
extern pDirect:byte
extern unk_858c20:byte
extern unk_c88694:byte
extern unk_c88698:byte
extern unk_c8869c:byte
extern unk_c886a8:byte
extern unk_c886ac:byte
extern unk_c886b8:byte
extern unk_c886bc:byte
public _Z21SetFlashyColours_Mildf
public loc_735baf
.text segment byte public use32 'CODE'
_Z21SetFlashyColours_Mildf:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ah, 1
je short loc_735baf
mov eax, dword ptr ds:[DirectionalLightColourForFrame]
mov ecx, dword ptr ds:[unk_c886b8]
mov edx, dword ptr ds:[unk_c886bc]
mov dword ptr ds:[unk_c88694], eax
mov eax, dword ptr ds:[pAmbient]
push offset color_C886A4
push eax
mov dword ptr ds:[color_C886A4], 03F266666h
mov dword ptr ds:[unk_c886a8], 03F266666h
mov dword ptr ds:[unk_c886ac], 03F266666h
mov dword ptr ds:[unk_c88698], ecx
mov dword ptr ds:[unk_c8869c], edx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset unk_c88694
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
loc_735baf:
fld dword ptr [esp + 4]
push ecx
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp]
call near ptr _Z31SetAmbientAndDirectionalColoursf
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
