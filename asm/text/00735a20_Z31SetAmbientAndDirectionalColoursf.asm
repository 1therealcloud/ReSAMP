.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AmbientLightColourForFrame:byte
extern DirectionalLightColourForFrame:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern color_C886A4:byte
extern pAmbient:byte
extern pDirect:byte
extern unk_c88694:byte
extern unk_c88698:byte
extern unk_c8869c:byte
extern unk_c886a8:byte
extern unk_c886ac:byte
extern unk_c886b8:byte
extern unk_c886bc:byte
extern unk_c886d8:byte
extern unk_c886dc:byte
public _Z31SetAmbientAndDirectionalColoursf
.text segment byte public use32 'CODE'
_Z31SetAmbientAndDirectionalColoursf:
fld dword ptr ds:[AmbientLightColourForFrame]
mov eax, dword ptr ds:[pAmbient]
fmul dword ptr [esp + 4]
push offset color_C886A4
push eax
fstp dword ptr ds:[color_C886A4]
fld dword ptr ds:[unk_c886d8]
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c886a8]
fld dword ptr ds:[unk_c886dc]
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c886ac]
fld dword ptr ds:[DirectionalLightColourForFrame]
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c88694]
fld dword ptr ds:[unk_c886b8]
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c88698]
fld dword ptr ds:[unk_c886bc]
fmul dword ptr [esp + 0Ch]
fstp dword ptr ds:[unk_c8869c]
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset unk_c88694
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
