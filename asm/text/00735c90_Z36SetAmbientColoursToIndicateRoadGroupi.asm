.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IndicateB:byte
extern IndicateG:byte
extern IndicateR:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern color_C886A4:byte
extern pAmbient:byte
extern unk_859a3c:byte
extern unk_c886a8:byte
extern unk_c886ac:byte
public _Z36SetAmbientColoursToIndicateRoadGroupi
.text segment byte public use32 'CODE'
_Z36SetAmbientColoursToIndicateRoadGroupi:
mov eax, dword ptr [esp + 4]
cdq
mov ecx, 7
idiv ecx
push offset color_C886A4
movzx eax, byte ptr [edx + IndicateR]
movzx ecx, byte ptr [edx + IndicateG]
movzx edx, byte ptr [edx + IndicateB]
mov dword ptr [esp + 8], eax
mov eax, dword ptr ds:[pAmbient]
push eax
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr ds:[color_C886A4]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr ds:[unk_c886a8]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr ds:[unk_c886ac]
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
