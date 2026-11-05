.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar10LimitToMapEPfS0_:near
extern _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_858c54:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_ba67a1:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar24ShowRadarTraceWithHeightEffjhhhhh
public loc_5840b6
public loc_5840fe
public loc_58417e
public loc_5841f8
public loc_58421d
public loc_58423c
public loc_5842b4
public loc_584337
public loc_58435c
public loc_58437d
public loc_5843fa
public loc_584479
.text segment byte public use32 'CODE'
_ZN6CRadar24ShowRadarTraceWithHeightEffjhhhhh:
mov al, byte ptr ds:[unk_ba67a1]
sub esp, 040h
test al, al
je short loc_5840b6
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 048h]
fmul dword ptr ds:[unk_859520]
push ecx
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
call near ptr _ZN6CRadar10LimitToMapEPfS0_
add esp, 8
loc_5840b6:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
push 0
push 1
call dword ptr [edx + 020h]
movzx eax, byte ptr [esp + 074h]
add esp, 8
sub eax, 0
je near ptr loc_584337
dec eax
je near ptr loc_5841f8
dec eax
jne near ptr loc_584479
mov esi, dword ptr [esp + 058h]
lea eax, [esi + 1]
test eax, eax
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
jge short loc_5840fe
fadd dword ptr ds:[unk_858c54]
loc_5840fe:
fild dword ptr ds:[unk_c17044]
mov edi, dword ptr [esp + 068h]
push edi
push 0
fmul dword ptr ds:[unk_859520]
push 0
push 0
lea ecx, [esp + 024h]
fmul st(0), st(1)
fld dword ptr [esp + 060h]
fsub st(0), st(1)
fstp dword ptr [esp + 03Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul st(0), st(2)
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 064h]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 048h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 044h]
fstp st(0)
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 040h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
test esi, esi
mov dword ptr [esp + 06Ch], esi
fild dword ptr [esp + 06Ch]
jge short loc_58417e
fadd dword ptr ds:[unk_858c54]
loc_58417e:
fild dword ptr ds:[unk_c17044]
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_859520]
push edi
push edx
push eax
fmul st(0), st(1)
fld dword ptr [esp + 05Ch]
push ecx
lea ecx, [esp + 028h]
fsub st(0), st(1)
fstp dword ptr [esp + 04Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul st(0), st(2)
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 064h]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 058h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 054h]
fstp st(0)
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 050h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 040h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
pop edi
pop esi
pop ebx
add esp, 040h
ret
loc_5841f8:
mov edi, dword ptr [esp + 058h]
fild dword ptr ds:[unk_c17048]
lea eax, [edi + 2]
test eax, eax
fmul dword ptr ds:[unk_859524]
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
jge short loc_58421d
fadd dword ptr ds:[unk_858c54]
loc_58421d:
fmul st(0), st(1)
lea ecx, [edi + 3]
test ecx, ecx
mov dword ptr [esp + 06Ch], ecx
fsubr dword ptr [esp + 054h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 06Ch]
jge short loc_58423c
fadd dword ptr ds:[unk_858c54]
loc_58423c:
fild dword ptr ds:[unk_c17044]
mov ebx, dword ptr [esp + 068h]
push ebx
push 0
fmul dword ptr ds:[unk_859520]
push 0
push 0
lea ecx, [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 07Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 01Ch]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 050h]
mov esi, dword ptr [esp + 050h]
fsub dword ptr [esp + 06Ch]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr [esp + 060h]
push ecx
fstp dword ptr [esp]
push eax
push esi
push eax
push esi
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
inc edi
test edi, edi
mov dword ptr [esp + 06Ch], edi
fild dword ptr [esp + 06Ch]
jge short loc_5842b4
fadd dword ptr ds:[unk_858c54]
loc_5842b4:
fild dword ptr ds:[unk_c17048]
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_859524]
push ebx
push edx
push eax
fmul st(0), st(1)
fld dword ptr [esp + 060h]
push ecx
lea ecx, [esp + 030h]
fsub st(0), st(1)
fstp dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul st(0), st(2)
fstp dword ptr [esp + 07Ch]
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 020h]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 010h]
fsub dword ptr [esp + 070h]
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 020h]
fadd dword ptr [esp + 060h]
push ecx
fstp dword ptr [esp]
push eax
push esi
push eax
push esi
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
pop edi
pop esi
pop ebx
add esp, 040h
ret
loc_584337:
mov edi, dword ptr [esp + 058h]
fild dword ptr ds:[unk_c17048]
lea edx, [edi + 3]
test edx, edx
fmul dword ptr ds:[unk_859524]
mov dword ptr [esp + 06Ch], edx
fild dword ptr [esp + 06Ch]
jge short loc_58435c
fadd dword ptr ds:[unk_858c54]
loc_58435c:
fld st(0)
lea eax, [edi + 2]
test eax, eax
fmul st(0), st(2)
mov dword ptr [esp + 06Ch], eax
fsubr dword ptr [esp + 054h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 06Ch]
jge short loc_58437d
fadd dword ptr ds:[unk_858c54]
loc_58437d:
mov ebx, dword ptr [esp + 068h]
fmul st(0), st(2)
push ebx
push 0
fadd dword ptr [esp + 05Ch]
push 0
push 0
fstp dword ptr [esp + 01Ch]
lea ecx, [esp + 034h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul st(0), st(1)
fstp dword ptr [esp + 07Ch]
fstp st(0)
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
mov esi, dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 06Ch]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push esi
push eax
mov eax, dword ptr [esp + 01Ch]
push esi
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 08Ch]
push ecx
fadd dword ptr [esp + 074h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
inc edi
test edi, edi
mov dword ptr [esp + 06Ch], edi
fild dword ptr [esp + 06Ch]
jge short loc_5843fa
fadd dword ptr ds:[unk_858c54]
loc_5843fa:
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 060h]
mov eax, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_859524]
push ebx
push ecx
push edx
fmul st(0), st(1)
fld dword ptr [esp + 060h]
push eax
lea ecx, [esp + 038h]
fsub st(0), st(1)
fstp dword ptr [esp + 01Ch]
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul st(0), st(1)
fstp dword ptr [esp + 07Ch]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 010h]
fsub dword ptr [esp + 070h]
push eax
push esi
push eax
mov eax, dword ptr [esp + 020h]
push esi
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 08Ch]
push ecx
fadd dword ptr [esp + 074h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
loc_584479:
pop edi
pop esi
pop ebx
add esp, 040h
ret
.text ends
end
