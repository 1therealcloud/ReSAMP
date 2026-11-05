.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AmbientLightColourForFrame_PedsCarsAndObjects:byte
extern DirectionalLightColourForFrame:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern _ZN10CTimeCycle29m_BrightnessAddedToAmbientRedE:byte
extern _ZN10CTimeCycle30m_BrightnessAddedToAmbientBlueE:byte
extern _ZN10CTimeCycle31m_BrightnessAddedToAmbientGreenE:byte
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
extern unk_c886c8:byte
extern unk_c886cc:byte
public _Z36SetLightColoursForPedsCarsAndObjectsf
.text segment byte public use32 'CODE'
_Z36SetLightColoursForPedsCarsAndObjectsf:
fld dword ptr ds:[AmbientLightColourForFrame_PedsCarsAndObjects]
mov eax, dword ptr ds:[pAmbient]
fmul dword ptr [esp + 4]
push offset color_C886A4
fld dword ptr ds:[unk_c886c8]
push eax
fmul dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_c886cc]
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
fld dword ptr ds:[_ZN10CTimeCycle29m_BrightnessAddedToAmbientRedE]
fadd st(0), st(2)
fstp dword ptr ds:[color_C886A4]
fld dword ptr ds:[_ZN10CTimeCycle31m_BrightnessAddedToAmbientGreenE]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c886a8]
fstp st(0)
fstp st(0)
fld dword ptr ds:[_ZN10CTimeCycle30m_BrightnessAddedToAmbientBlueE]
fadd dword ptr ds:[unk_c886ac]
fstp dword ptr ds:[unk_c886ac]
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push offset unk_c88694
push ecx
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
