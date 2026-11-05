.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern fOne:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern unk_baa24c:byte
public _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
.text segment byte public use32 'CODE'
_ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_:
sub esp, 8
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_baa24c]
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld st(0)
fmul st(0), st(3)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr ds:[fRadarRotationCos]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr ds:[fRadarRotationCos]
fmul st(0), st(1)
fld dword ptr ds:[fRadarRotationSin]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fsubp st(1), st(0)
fstp dword ptr [eax + 4]
fstp st(0)
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
