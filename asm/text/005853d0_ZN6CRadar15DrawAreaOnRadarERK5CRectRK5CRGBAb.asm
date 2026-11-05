.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_:near
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA:near
extern _im2DRenderPrimitive:near
extern fOne:byte
extern fRadarLoadedTilesLowrX:byte
extern fRadarLoadedTilesLowrY:byte
extern fRadarLoadedTilesUprX:byte
extern fRadarLoadedTilesUprY:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_ba67a1:byte
extern unk_baa24c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb
public loc_585431
public loc_5855e0
public loc_58568e
public loc_58569b
public loc_5856eb
public loc_5856ec
.text segment byte public use32 'CODE'
_ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb:
mov al, byte ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
sub esp, 012Ch
test al, al
jne short loc_585431
fld dword ptr [ecx]
fcomp dword ptr ds:[fRadarLoadedTilesLowrX]
fnstsw ax
test ah, 041h
je near ptr loc_5856ec
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[fRadarLoadedTilesUprX]
fnstsw ax
test ah, 5
jnp near ptr loc_5856ec
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fRadarLoadedTilesUprY]
fnstsw ax
test ah, 041h
je near ptr loc_5856ec
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[fRadarLoadedTilesLowrY]
fnstsw ax
test ah, 5
jnp near ptr loc_5856ec
loc_585431:
fld dword ptr [ecx]
mov eax, dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 0Ch]
fxch st(1)
mov dword ptr [esp + 034h], eax
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 03Ch], eax
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
mov dword ptr [esp + 040h], edx
mov eax, dword ptr [ecx]
fsub dword ptr ds:[unk_baa24c]
mov ecx, edx
push edi
mov dword ptr [esp + 048h], eax
fstp dword ptr [esp + 8]
mov dword ptr [esp + 04Ch], ecx
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld st(0)
fld dword ptr [esp + 4]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr [esp + 8]
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[fRadarRotationCos]
fxch st(1)
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 038h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [esp + 03Ch]
fsub dword ptr ds:[unk_baa24c]
fld st(2)
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 4]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr [esp + 4]
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr [esp + 4]
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 040h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [esp + 044h]
fsub dword ptr ds:[unk_baa24c]
fld st(2)
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 4]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr [esp + 4]
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr [esp + 4]
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 048h]
lea edx, [esp + 010h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
push edx
fld dword ptr [esp + 050h]
lea eax, [esp + 0B4h]
fsub dword ptr ds:[unk_baa24c]
push eax
fstp dword ptr [esp + 010h]
fxch st(1)
fst dword ptr [esp + 014h]
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[fRadarRotationCos]
fxch st(1)
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 034h]
call near ptr _ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_5856eb
jle near ptr loc_58569b
push ebx
mov bl, byte ptr ds:[unk_ba67a1]
push ebp
push esi
xor edx, edx
mov ebp, edi
mov edi, edi
loc_5855e0:
fld dword ptr ds:[fRadarRotationCos]
lea eax, [esp + edx*1 + 0BCh]
fmul dword ptr [eax]
push eax
fld dword ptr ds:[fRadarRotationSin]
lea esi, [esp + edx*1 + 0100h]
fmul dword ptr [esp + edx*1 + 0C4h]
push esi
fsubp st(1), st(0)
fmul dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fadd dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fstp dword ptr [esp + edx*1 + 044h]
fld dword ptr ds:[fRadarRotationCos]
fmul dword ptr [esp + edx*1 + 0C8h]
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fadd dword ptr ds:[unk_baa24c]
fstp dword ptr [esp + edx*1 + 048h]
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
add esp, 8
test bl, bl
je short loc_58568e
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esi]
fmul dword ptr [esp + edx*1 + 07Ch]
fstp dword ptr [esp + edx*1 + 07Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fld st(0)
fmul dword ptr [esp + edx*1 + 0100h]
fstp dword ptr [esp + edx*1 + 0100h]
fmul dword ptr [esp + edx*1 + 080h]
fstp dword ptr [esp + edx*1 + 080h]
loc_58568e:
add edx, 8
dec ebp
jne near ptr loc_5855e0
pop esi
pop ebp
pop ebx
loc_58569b:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 0148h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 0108h]
push edx
push edi
call near ptr _ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA
add esp, 020h
cmp edi, 2
jle short loc_5856eb
push edi
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 0Ch
loc_5856eb:
pop edi
loc_5856ec:
add esp, 012Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
