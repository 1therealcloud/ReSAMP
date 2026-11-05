.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern unk_baa24c:byte
public _ZN6CRadar35TransformRadarPointToRealWorldSpaceER9CVector2DRKS0_
.text segment byte public use32 'CODE'
_ZN6CRadar35TransformRadarPointToRealWorldSpaceER9CVector2DRKS0_:
mov ecx, dword ptr [esp + 8]
fld dword ptr ds:[fRadarRotationCos]
fmul dword ptr [ecx]
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr ds:[fRadarRotationCos]
fmul dword ptr [ecx + 4]
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fld dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fmul dword ptr [eax]
fstp dword ptr [eax]
fmul dword ptr [eax + 4]
fst dword ptr [eax + 4]
fld dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fadd dword ptr [eax]
fstp dword ptr [eax]
fadd dword ptr ds:[unk_baa24c]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h
.text ends
end
