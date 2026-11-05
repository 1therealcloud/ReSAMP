.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _Z17GetTextureCornersiiP9CVector2D:near
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_:near
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _im2DRenderPrimitive:near
extern fOne:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern gRadarTextures:byte
extern unk_858f44:byte
extern unk_859a94:byte
extern unk_866b7c:byte
extern unk_baa24c:byte
public _ZN6CRadar16DrawRadarSectionEiii
public loc_586145
public loc_58614a
public loc_586155
public loc_586161
public loc_58619c
public loc_5861a4
public loc_5861c1
public loc_586380
public loc_58641a
public loc_586462
public loc_5864ab
public loc_5864ea
public loc_586508
public loc_586509
.text segment byte public use32 'CODE'
_ZN6CRadar16DrawRadarSectionEiii:
sub esp, 0130h
push ebx
push ebp
mov ebp, dword ptr [esp + 0140h]
push esi
mov esi, dword ptr [esp + 0140h]
lea eax, [esp + 03Ch]
push eax
push ebp
push esi
xor ebx, ebx
call near ptr _Z17GetTextureCornersiiP9CVector2D
add esp, 0Ch
test esi, esi
mov byte ptr [esp + 0Fh], bl
jl short loc_586145
cmp esi, 0Bh
jle short loc_58614a
loc_586145:
mov byte ptr [esp + 0Fh], 1
loc_58614a:
test ebp, ebp
jge short loc_586155
mov byte ptr [esp + 0Fh], 1
jmp short loc_5861c1
loc_586155:
cmp ebp, 0Bh
jle short loc_586161
mov byte ptr [esp + 0Fh], 1
jmp short loc_5861c1
loc_586161:
mov al, byte ptr [esp + 0Fh]
test al, al
jne short loc_5861c1
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test al, al
jne short loc_5861c1
lea ecx, [ebp + ebp*2]
lea eax, [esi + ecx*4]
mov eax, dword ptr [eax*4 + gRadarTextures]
cmp eax, -1
je near ptr loc_586509
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_58619c
xor eax, eax
jmp short loc_5861a4
loc_58619c:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_5861a4:
mov eax, dword ptr [eax]
test eax, eax
je near ptr loc_586509
push eax
call near ptr _Z15GetFirstTextureP15RwTexDictionary
mov ebx, eax
add esp, 4
test ebx, ebx
je near ptr loc_586509
loc_5861c1:
fld dword ptr [esp + 03Ch]
push edi
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 044h]
fsub dword ptr ds:[unk_baa24c]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld st(0)
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr [esp + 01Ch]
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[fRadarRotationCos]
fxch st(1)
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 048h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [esp + 04Ch]
fsub dword ptr ds:[unk_baa24c]
fld st(2)
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 018h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 050h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [esp + 054h]
fsub dword ptr ds:[unk_baa24c]
fld st(2)
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 018h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 058h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fld dword ptr [esp + 05Ch]
fsub dword ptr ds:[unk_baa24c]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fst dword ptr [esp + 014h]
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld st(2)
lea edx, [esp + 020h]
fmul dword ptr ds:[fRadarRotationCos]
push edx
lea eax, [esp + 0C4h]
push eax
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fmul dword ptr ds:[fRadarRotationCos]
fxch st(1)
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 044h]
call near ptr _ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_586508
jle near ptr loc_58641a
imul esi, esi, 01F4h
mov ecx, 0Ch
sub ecx, ebp
imul ecx, ecx, 01F4h
mov dword ptr [esp + 014h], esi
xor edx, edx
mov esi, edi
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fsub dword ptr ds:[unk_859a94]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 014h]
fsub dword ptr ds:[unk_859a94]
fstp dword ptr [esp + 014h]
jmp short loc_586380
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_586380:
fld dword ptr ds:[fRadarRotationCos]
lea eax, [esp + edx*1 + 0C0h]
fmul dword ptr [eax]
push eax
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [esp + edx*1 + 0C8h]
fsubp st(1), st(0)
fmul dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fadd dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fstp dword ptr [esp + edx*1 + 044h]
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [eax]
lea eax, [esp + edx*1 + 0104h]
fld dword ptr ds:[fRadarRotationCos]
push eax
fmul dword ptr [esp + edx*1 + 0CCh]
faddp st(1), st(0)
fmul dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fadd dword ptr ds:[unk_baa24c]
fstp dword ptr [esp + edx*1 + 04Ch]
fld dword ptr [esp + edx*1 + 048h]
fsub dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858f44]
fstp dword ptr [esp + edx*1 + 088h]
fld dword ptr [esp + edx*1 + 04Ch]
fsub dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_866b7c]
fstp dword ptr [esp + edx*1 + 08Ch]
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
add esp, 8
add edx, 8
dec esi
jne near ptr loc_586380
loc_58641a:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_586462
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [ecx + 020h]
add esp, 8
push 0FFh
push 0AAh
push 089h
push 06Fh
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 084h]
push edx
lea eax, [esp + 0108h]
push eax
jmp near ptr loc_5864ea
loc_586462:
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test al, al
je short loc_5864ab
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [ecx + 020h]
add esp, 8
push 0FFh
push 0CCh
push 0CCh
push 0CCh
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 084h]
push edx
lea eax, [esp + 0108h]
push eax
jmp short loc_5864ea
loc_5864ab:
mov ecx, dword ptr [ebx]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
add esp, 8
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 0108h]
push ecx
loc_5864ea:
push edi
call near ptr _ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA
add esp, 010h
cmp edi, 2
jle short loc_586508
push edi
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 0Ch
loc_586508:
pop edi
loc_586509:
pop esi
pop ebp
pop ebx
add esp, 0130h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
