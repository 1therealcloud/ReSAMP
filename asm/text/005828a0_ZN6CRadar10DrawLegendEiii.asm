.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CRadar15ArrowBlipColourE:byte
extern _ZN6CRadar16RadarBlipSpritesE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern __ftol2:near
extern aLg_01:byte
extern aLg_02:byte
extern aLg_03:byte
extern aLg_04:byte
extern aLg_05:byte
extern aLg_06:byte
extern aLg_07:byte
extern aLg_09:byte
extern aLg_10:byte
extern aLg_11:byte
extern aLg_12:byte
extern aLg_13:byte
extern aLg_15:byte
extern aLg_16:byte
extern aLg_17:byte
extern aLg_18:byte
extern aLg_19:byte
extern aLg_20:byte
extern aLg_21:byte
extern aLg_22:byte
extern aLg_23:byte
extern aLg_24:byte
extern aLg_25:byte
extern aLg_26:byte
extern aLg_27:byte
extern aLg_28:byte
extern aLg_29:byte
extern aLg_30:byte
extern aLg_31:byte
extern aLg_32:byte
extern aLg_33:byte
extern aLg_34:byte
extern aLg_35:byte
extern aLg_36:byte
extern aLg_37:byte
extern aLg_39:byte
extern aLg_40:byte
extern aLg_41:byte
extern aLg_42:byte
extern aLg_43:byte
extern aLg_44:byte
extern aLg_45:byte
extern aLg_46:byte
extern aLg_47:byte
extern aLg_48:byte
extern aLg_49:byte
extern aLg_50:byte
extern aLg_51:byte
extern aLg_52:byte
extern aLg_53:byte
extern aLg_54:byte
extern aLg_55:byte
extern aLg_56:byte
extern aLg_57:byte
extern aLg_58:byte
extern aLg_59:byte
extern aLg_60:byte
extern aLg_61:byte
extern aLg_62:byte
extern aLg_63:byte
extern aLg_64:byte
extern aLg_65:byte
extern aLg_66:byte
extern aLg_67:byte
extern g_blendDist_:byte
extern unk_858b3c:byte
extern unk_858b44:byte
extern unk_858b90:byte
extern unk_858c80:byte
extern unk_858f48:byte
extern unk_859000:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_8599d0:byte
extern unk_baa350:byte
extern unk_baa354:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar10DrawLegendEiii
public loc_5828bb
public loc_5828cf
public loc_5828e3
public loc_5828f7
public loc_58290b
public loc_58291f
public loc_582933
public loc_582947
public loc_58295b
public loc_58296f
public loc_582983
public loc_582997
public loc_5829ab
public loc_5829bf
public loc_5829d3
public loc_5829e7
public loc_5829fb
public loc_582a0f
public loc_582a23
public loc_582a37
public loc_582a4b
public loc_582a5f
public loc_582a73
public loc_582a87
public loc_582a9b
public loc_582aaf
public loc_582ac3
public loc_582ad7
public loc_582aeb
public loc_582aff
public loc_582b13
public loc_582b27
public loc_582b3b
public loc_582b4f
public loc_582b63
public loc_582b77
public loc_582b8b
public loc_582b9f
public loc_582bb3
public loc_582bc7
public loc_582bdb
public loc_582bef
public loc_582c03
public loc_582c17
public loc_582c2b
public loc_582c3f
public loc_582c53
public loc_582c67
public loc_582c7b
public loc_582c8f
public loc_582ca3
public loc_582cb7
public loc_582ccb
public loc_582cdf
public loc_582cf3
public loc_582d07
public loc_582d1b
public loc_582d2c
public loc_582d3d
public loc_582d4e
public loc_582d5f
public loc_582d70
public loc_582d81
public loc_582d92
public loc_582da3
public loc_582da7
public loc_582e62
public loc_582ea4
public loc_582eaa
public loc_582fd8
public loc_5830d9
public loc_5831d3
public loc_5831d8
.text segment byte public use32 'CODE'
_ZN6CRadar10DrawLegendEiii:
sub esp, 038h
push esi
mov esi, dword ptr [esp + 048h]
lea eax, [esi + 5]
cmp eax, 044h
db 0Fh,087h,0EFh,04h,00h,00h ; ja 0x582da3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5831d8]
dd offset loc_5831d8
loc_5828bb:
push offset aLg_01
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5828cf:
push offset aLg_02
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5828e3:
push offset aLg_03
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5828f7:
push offset aLg_04
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_58290b:
push offset aLg_05
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_58291f:
push offset aLg_06
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582933:
push offset aLg_07
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582947:
push offset aLg_09
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_58295b:
push offset aLg_10
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_58296f:
push offset aLg_11
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582983:
push offset aLg_12
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582997:
push offset aLg_13
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5829ab:
push offset aLg_15
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5829bf:
push offset aLg_16
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5829d3:
push offset aLg_17
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5829e7:
push offset aLg_18
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_5829fb:
push offset aLg_19
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a0f:
push offset aLg_20
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a23:
push offset aLg_21
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a37:
push offset aLg_22
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a4b:
push offset aLg_23
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a5f:
push offset aLg_24
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a73:
push offset aLg_25
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a87:
push offset aLg_26
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582a9b:
push offset aLg_27
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582aaf:
push offset aLg_28
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582ac3:
push offset aLg_29
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582ad7:
push offset aLg_30
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582aeb:
push offset aLg_31
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582aff:
push offset aLg_32
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b13:
push offset aLg_33
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b27:
push offset aLg_34
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b3b:
push offset aLg_35
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b4f:
push offset aLg_36
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b63:
push offset aLg_37
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b77:
push offset aLg_39
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b8b:
push offset aLg_40
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582b9f:
push offset aLg_41
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582bb3:
push offset aLg_42
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582bc7:
push offset aLg_43
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582bdb:
push offset aLg_44
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582bef:
push offset aLg_45
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c03:
push offset aLg_46
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c17:
push offset aLg_47
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c2b:
push offset aLg_48
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c3f:
push offset aLg_51
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c53:
push offset aLg_52
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c67:
push offset aLg_53
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c7b:
push offset aLg_57
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582c8f:
push offset aLg_58
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582ca3:
push offset aLg_59
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582cb7:
push offset aLg_60
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582ccb:
push offset aLg_61
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582cdf:
push offset aLg_62
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582cf3:
push offset aLg_63
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582d07:
push offset aLg_64
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp near ptr loc_582da7
loc_582d1b:
push offset aLg_66
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d2c:
push offset aLg_67
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d3d:
push offset aLg_65
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d4e:
push offset aLg_49
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d5f:
push offset aLg_50
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d70:
push offset aLg_54
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d81:
push offset aLg_55
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582d92:
push offset aLg_56
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
jmp short loc_582da7
loc_582da3:
mov eax, dword ptr [esp + 044h]
loc_582da7:
fild dword ptr [esp + 044h]
push eax
sub esp, 8
fstp dword ptr [esp + 050h]
fild dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b3c]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
test esi, esi
jl short loc_582e62
fild dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 040h]
push 0FFh
fmul dword ptr ds:[unk_859520]
push 0FFh
push 0FFh
mov dword ptr [esp + 034h], ecx
fmul dword ptr ds:[unk_8599d0]
fld dword ptr [esp + 04Ch]
push 0FFh
lea ecx, [esp + 054h]
fadd st(0), st(1)
mov dword ptr [esp + 02Ch], eax
fstp dword ptr [esp + 034h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 020h]
push edx
lea ecx, [esi*4 + _ZN6CRadar16RadarBlipSpritesE]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
pop esi
add esp, 038h
ret
loc_582e62:
lea eax, [esi*4]
mov esi, dword ptr ds:[unk_baa354]
mov ecx, offset _ZN6CRadar15ArrowBlipColourE
sub ecx, eax
mov edx, dword ptr [ecx]
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov ecx, eax
sub ecx, esi
cmp ecx, 0258h
mov dword ptr [esp + 4], edx
jbe short loc_582eaa
mov dword ptr ds:[unk_baa354], eax
cmp byte ptr ds:[unk_baa350], 2
jne short loc_582ea4
mov byte ptr ds:[unk_baa350], 0
jmp short loc_582eaa
loc_582ea4:
inc byte ptr ds:[unk_baa350]
loc_582eaa:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fst dword ptr [esp + 048h]
fmul dword ptr ds:[unk_859000]
fadd dword ptr [esp + 040h]
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov dword ptr [esp + 040h], eax
fmul dword ptr ds:[unk_859524]
fst dword ptr [esp + 8]
fmul dword ptr ds:[unk_859000]
fadd dword ptr [esp + 044h]
call near ptr __ftol2
mov dword ptr [esp + 044h], eax
movzx eax, byte ptr ds:[unk_baa350]
sub eax, 0
je near ptr loc_5830d9
dec eax
je near ptr loc_582fd8
dec eax
jne near ptr loc_5831d3
fild dword ptr [esp + 040h]
push 0FFh
push 0
push 0
fstp dword ptr [esp + 04Ch]
push 0
fld dword ptr [esp + 058h]
lea ecx, [esp + 020h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esp + 050h]
fsub st(0), st(1)
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 054h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esp + 054h]
fsub st(0), st(1)
fstp dword ptr [esp + 038h]
fxch st(1)
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 034h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 020h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 0Ch]
push eax
fmul dword ptr ds:[unk_859520]
lea ecx, [esp + 038h]
push ecx
fmul dword ptr ds:[unk_858b90]
fld dword ptr [esp + 050h]
fsub st(0), st(1)
fstp dword ptr [esp + 03Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [esp + 054h]
fsub st(0), st(1)
fstp dword ptr [esp + 048h]
fxch st(1)
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 044h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 040h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 010h
pop esi
add esp, 038h
ret
loc_582fd8:
fild dword ptr [esp + 044h]
push 0FFh
push 0
push 0
fstp dword ptr [esp + 050h]
push 0
fild dword ptr ds:[unk_c17048]
lea ecx, [esp + 024h]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_858b44]
fmul st(0), st(1)
fsubr dword ptr [esp + 054h]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f48]
fstp dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858f48]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 040h]
mov esi, dword ptr [esp + 040h]
fsub dword ptr [esp + 048h]
push eax
mov eax, dword ptr [esp + 0Ch]
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr [esp + 050h]
push ecx
fstp dword ptr [esp]
push eax
push esi
push eax
push esi
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 024h
lea edx, [esp + 4]
fmul dword ptr ds:[unk_859524]
push edx
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esp + 048h]
fsub st(0), st(1)
fstp dword ptr [esp + 04Ch]
fild dword ptr ds:[unk_c17044]
mov eax, dword ptr [esp + 04Ch]
push eax
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858c80]
fxch st(1)
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 04Ch]
fsub st(0), st(1)
fstp dword ptr [esp]
push eax
mov eax, dword ptr [esp + 054h]
fadd dword ptr [esp + 050h]
push ecx
fstp dword ptr [esp]
push eax
push esi
push eax
push esi
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
pop esi
add esp, 038h
ret
loc_5830d9:
fild dword ptr [esp + 044h]
push 0FFh
push 0
push 0
fstp dword ptr [esp + 050h]
push 0
fild dword ptr ds:[unk_c17048]
lea ecx, [esp + 028h]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_858f48]
fmul st(0), st(1)
fsubr dword ptr [esp + 054h]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b44]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f48]
fstp dword ptr [esp + 058h]
call near ptr _ZN5CRGBAC2Ehhhh
mov esi, dword ptr [esp + 040h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 048h]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push esi
push eax
mov eax, dword ptr [esp + 018h]
push esi
push eax
push ecx
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 068h]
push ecx
fadd dword ptr [esp + 064h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 024h
lea eax, [esp + 4]
push eax
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esp + 048h]
fsub st(0), st(1)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fadd dword ptr [esp + 048h]
push eax
push esi
push eax
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esp + 054h]
fild dword ptr ds:[unk_c17044]
push esi
push eax
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esp + 05Ch]
fsub st(0), st(1)
fstp dword ptr [esp]
push eax
push ecx
fadd dword ptr [esp + 064h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
loc_5831d3:
pop esi
add esp, 038h
ret
loc_5831d8:
dd offset loc_582d92
dd offset loc_582d81
dd offset loc_582d70
dd offset loc_582d5f
dd offset loc_582d4e
dd offset loc_582da3
dd offset loc_582da3
dd offset loc_582da3
dd offset loc_5828bb
dd offset loc_582da3
dd offset loc_5828cf
dd offset loc_5828e3
dd offset loc_5828f7
dd offset loc_58290b
dd offset loc_58291f
dd offset loc_582933
dd offset loc_582d1b
dd offset loc_582947
dd offset loc_58295b
dd offset loc_58296f
dd offset loc_582983
dd offset loc_582997
dd offset loc_582d2c
dd offset loc_5829ab
dd offset loc_5829bf
dd offset loc_5829d3
dd offset loc_5829e7
dd offset loc_5829fb
dd offset loc_582a0f
dd offset loc_582a23
dd offset loc_582a37
dd offset loc_582a4b
dd offset loc_582a5f
dd offset loc_582a73
dd offset loc_582a87
dd offset loc_582a9b
dd offset loc_582aaf
dd offset loc_582ac3
dd offset loc_582ad7
dd offset loc_582aeb
dd offset loc_582aff
dd offset loc_582b13
dd offset loc_582cf3
dd offset loc_582b3b
dd offset loc_582b4f
dd offset loc_582b63
dd offset loc_582d07
dd offset loc_582b77
dd offset loc_582b8b
dd offset loc_582b9f
dd offset loc_582bb3
dd offset loc_582bc7
dd offset loc_582bdb
dd offset loc_582bef
dd offset loc_582c03
dd offset loc_582c17
dd offset loc_582c2b
dd offset loc_582c3f
dd offset loc_582c53
dd offset loc_582c67
dd offset loc_582c7b
dd offset loc_582da3
dd offset loc_582d3d
dd offset loc_582c8f
dd offset loc_582ca3
dd offset loc_582cb7
dd offset loc_582ccb
dd offset loc_582cdf
dd offset loc_582b27
nop
nop
nop
nop
.text ends
end
