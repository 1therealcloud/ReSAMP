.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN10CSpecialFX14SnapShotFramesE:byte
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
extern _ZN10CSpecialFX8bLiftCamE:byte
extern _ZN10CSpecialFX9bVideoCamE:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern __ftol2:near
extern _rand:near
extern aD:byte
extern fVehicleLODDistance:byte
extern gGxtString:byte
extern gString:byte
extern sprintf:near
extern unk_858c54:byte
extern unk_858ce8:byte
extern unk_858f50:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_863990:byte
extern unk_b6f081:byte
extern unk_b6f24c:byte
extern unk_b6f25c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN10CSpecialFX11Render2DFXsEv
public loc_721780
public loc_721879
public loc_7218a9
public loc_72192f
public loc_7219c5
public loc_721abe
public loc_721aee
public loc_721b80
public loc_721bfc
public loc_721c5f
public loc_721c9b
public loc_721d1c
.text segment byte public use32 'CODE'
_ZN10CSpecialFX11Render2DFXsEv:
mov al, byte ptr ds:[_ZN10CSpecialFX9bVideoCamE]
sub esp, 028h
test al, al
push esi
je near ptr loc_72192f
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 1
call near ptr _ZN5CFont14SetOrientationEh
add esp, 018h
push 0C8h
push 0
push 0FFh
push 0
lea ecx, [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and ecx, 03Fh
push ecx
push offset aD
push offset gString
call near ptr sprintf
push offset gGxtString
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
mov ecx, dword ptr ds:[unk_c17048]
shl ecx, 3
mov eax, 066666667h
imul ecx
mov ecx, dword ptr ds:[unk_c17044]
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 024h], edx
shl ecx, 3
mov eax, 066666667h
fild dword ptr [esp + 024h]
imul ecx
sar edx, 2
mov ecx, edx
add esp, 01Ch
shr ecx, 01Fh
push offset gGxtString
sub esp, 8
add edx, ecx
mov dword ptr [esp + 014h], edx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 014h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr ds:[unk_c17048]
add esp, 0Ch
test eax, eax
jle near ptr loc_721879
mov esi, 3
mov dword ptr [esp + 8], esi
loc_721780:
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
lea ecx, [esi - 2]
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
add esp, 010h
push 064h
lea edx, [esi - 3]
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], edx
fild dword ptr ds:[unk_c17044]
push 0
push 064h
push 0
fstp dword ptr [esp + 014h]
lea ecx, [esp + 024h]
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 01Ch]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
fild dword ptr [esp + 03Ch]
add esp, 034h
push 096h
fstp dword ptr [esp + 010h]
lea edx, [esi - 1]
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 014h], edx
push 0
push 0
fstp dword ptr [esp + 010h]
push 0
fild dword ptr [esp + 020h]
lea ecx, [esp + 028h]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 020h]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
mov ecx, dword ptr ds:[unk_c17048]
add esi, 4
lea eax, [esi - 3]
add esp, 024h
cmp eax, ecx
mov dword ptr [esp + 8], esi
jl near ptr loc_721780
loc_721879:
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and ecx, 07FFh
test ecx, ecx
fadd dword ptr ds:[fVehicleLODDistance]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_863990]
fild dword ptr [esp + 018h]
jge short loc_7218a9
fadd dword ptr ds:[unk_858c54]
loc_7218a9:
fmulp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fsub dword ptr ds:[fVehicleLODDistance]
call near ptr __ftol2
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
mov dword ptr [esp + 018h], eax
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
fild dword ptr [esp + 020h]
add esp, 010h
push 03Ch
fst dword ptr [esp + 0Ch]
push 0
fadd dword ptr ds:[fVehicleLODDistance]
push 064h
push 0
lea ecx, [esp + 028h]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 018h]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
loc_72192f:
mov al, byte ptr ds:[_ZN10CSpecialFX8bLiftCamE]
test al, al
je near ptr loc_721bfc
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
add esp, 018h
push 0C8h
push 064h
push 064h
push 064h
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 8
test eax, eax
jle near ptr loc_721abe
mov esi, 3
mov dword ptr [esp + 8], esi
loc_7219c5:
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
lea ecx, [esi - 2]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
add esp, 010h
push 064h
fstp dword ptr [esp + 010h]
lea edx, [esi - 3]
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 014h], edx
push 064h
push 064h
fstp dword ptr [esp + 010h]
push 064h
fild dword ptr [esp + 020h]
lea ecx, [esp + 028h]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 020h]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
fild dword ptr [esp + 03Ch]
add esp, 034h
push 096h
fstp dword ptr [esp + 010h]
lea edx, [esi - 1]
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 014h], edx
push 0
push 0
fstp dword ptr [esp + 010h]
push 0
fild dword ptr [esp + 020h]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 020h]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
mov ecx, dword ptr ds:[unk_c17048]
add esi, 4
lea eax, [esi - 3]
add esp, 024h
cmp eax, ecx
mov dword ptr [esp + 8], esi
jl near ptr loc_7219c5
loc_721abe:
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and ecx, 07FFh
test ecx, ecx
fadd dword ptr ds:[fVehicleLODDistance]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_863990]
fild dword ptr [esp + 018h]
jge short loc_721aee
fadd dword ptr ds:[unk_858c54]
loc_721aee:
fmulp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fsub dword ptr ds:[fVehicleLODDistance]
call near ptr __ftol2
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
mov dword ptr [esp + 018h], eax
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
fild dword ptr [esp + 020h]
add esp, 010h
push 03Ch
fst dword ptr [esp + 0Ch]
push 064h
fadd dword ptr ds:[fVehicleLODDistance]
push 064h
push 064h
lea ecx, [esp + 028h]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
push eax
mov eax, dword ptr [esp + 018h]
push 0
push eax
push ecx
push eax
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
mov esi, 0C8h
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_721b80:
call near ptr _rand
cdq
idiv dword ptr ds:[unk_c17044]
mov edi, edx
mov dword ptr [esp + 014h], edi
call near ptr _rand
fild dword ptr [esp + 014h]
cdq
idiv dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 020h]
add edi, 014h
mov dword ptr [esp + 014h], edi
push 040h
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
add edx, 2
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 024h]
fstp dword ptr [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
dec esi
jne short loc_721b80
pop edi
loc_721bfc:
mov al, byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE]
test al, al
je near ptr loc_721d1c
movzx edx, byte ptr ds:[unk_b6f081]
mov ecx, dword ptr ds:[_ZN10CSpecialFX14SnapShotFramesE]
imul edx, edx, 0238h
mov dword ptr [edx + unk_b6f24c], 0
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
inc ecx
cmp ecx, 014h
mov dword ptr [eax + unk_b6f25c], 0
mov dword ptr ds:[_ZN10CSpecialFX14SnapShotFramesE], ecx
jbe short loc_721c5f
mov byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE], 0
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
pop esi
add esp, 028h
ret
loc_721c5f:
cmp ecx, 0Ah
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 0
jae near ptr loc_721d1c
imul ecx, ecx, 0FFh
mov eax, 0CCCCCCCDh
mul ecx
shr edx, 3
mov ecx, 0FFh
sub ecx, edx
test ecx, ecx
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
jge short loc_721c9b
fadd dword ptr ds:[unk_858c54]
loc_721c9b:
fmul dword ptr ds:[unk_858f50]
call near ptr __ftol2
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
mov esi, eax
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
fild dword ptr ds:[unk_c17048]
add esp, 010h
push esi
push esi
fstp dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17044]
push esi
push esi
lea ecx, [esp + 028h]
fstp dword ptr [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
push eax
push 0
push 0
push ecx
push 0
push 0
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
add esp, 034h
loc_721d1c:
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
