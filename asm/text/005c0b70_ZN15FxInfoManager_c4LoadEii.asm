.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN15FxInfoManager_c9AddFxInfoEi:near
extern aFx_info_animtex:byte
extern aFx_info_attra_0:byte
extern aFx_info_attract:byte
extern aFx_info_colour_:byte
extern aFx_info_colourb:byte
extern aFx_info_colourr:byte
extern aFx_info_dir_dat:byte
extern aFx_info_emangle:byte
extern aFx_info_emdir_d:byte
extern aFx_info_emlife_:byte
extern aFx_info_empos_d:byte
extern aFx_info_emrate_:byte
extern aFx_info_emrotat:byte
extern aFx_info_emsize_:byte
extern aFx_info_emspeed:byte
extern aFx_info_emweath:byte
extern aFx_info_flat_da:byte
extern aFx_info_float_d:byte
extern aFx_info_force_d:byte
extern aFx_info_frictio:byte
extern aFx_info_groundc:byte
extern aFx_info_heathaz:byte
extern aFx_info_jitter_:byte
extern aFx_info_noise_d:byte
extern aFx_info_rotspee:byte
extern aFx_info_selflit:byte
extern aFx_info_size_da:byte
extern aFx_info_smoke_d:byte
extern aFx_info_spriter:byte
extern aFx_info_trail_d:byte
extern aFx_info_underwa:byte
extern aFx_info_wind_da:byte
extern aS:byte
extern aSD_0:byte
extern sscanf:near
extern unk_86b1d0:byte
extern unk_a9af2c:byte
public _ZN15FxInfoManager_c4LoadEii
public loc_5c0c00
public loc_5c0c53
public loc_5c0c71
public loc_5c0c8f
public loc_5c0cad
public loc_5c0ccb
public loc_5c0ce9
public loc_5c0d07
public loc_5c0d25
public loc_5c0d43
public loc_5c0d9d
public loc_5c0da7
public loc_5c0e01
public loc_5c0e0b
public loc_5c0e65
public loc_5c0e6f
public loc_5c0ec9
public loc_5c0ed3
public loc_5c0f2d
public loc_5c0f37
public loc_5c0f91
public loc_5c0f9b
public loc_5c0ff5
public loc_5c0fff
public loc_5c1059
public loc_5c1063
public loc_5c10bd
public loc_5c10c7
public loc_5c1121
public loc_5c112b
public loc_5c1185
public loc_5c118f
public loc_5c11e9
public loc_5c11f3
public loc_5c124d
public loc_5c1257
public loc_5c12b1
public loc_5c12bb
public loc_5c1315
public loc_5c131f
public loc_5c1379
public loc_5c1383
public loc_5c13dd
public loc_5c13e7
public loc_5c1441
public loc_5c144b
public loc_5c14a5
public loc_5c14af
public loc_5c1509
public loc_5c1513
public loc_5c156d
public loc_5c1577
public loc_5c15d1
public loc_5c15d8
public loc_5c1636
public loc_5c163b
public loc_5c1676
public loc_5c16a6
public loc_5c16b4
public loc_5c16c6
public loc_5c16d2
public loc_5c16de
.text segment byte public use32 'CODE'
_ZN15FxInfoManager_c4LoadEii:
sub esp, 0188h
push ebx
mov ebx, dword ptr [esp + 0190h]
push ebp
push 0100h
lea eax, [esp + 094h]
push eax
push ebx
mov ebp, ecx
call near ptr _Z8ReadLineiPci
push 0100h
lea ecx, [esp + 0A0h]
push ecx
push ebx
call near ptr _Z8ReadLineiPci
push ebp
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 0B0h]
push offset aSD_0
push eax
call near ptr sscanf
mov ecx, dword ptr [ebp]
add esp, 028h
shl ecx, 2
push 4
push ecx
mov ecx, offset unk_a9af2c
mov byte ptr [ebp + 8], 0FFh
mov byte ptr [ebp + 9], 0FFh
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [ebp + 4], eax
cmp dword ptr [ebp], 0
mov dword ptr [esp + 8], 0
jle near ptr loc_5c16c6
push esi
push edi
jmp short loc_5c0c00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c0c00:
push 0100h
lea edx, [esp + 09Ch]
push edx
push ebx
mov dword ptr [esp + 020h], 1
call near ptr _Z8ReadLineiPci
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 0A8h]
push offset aS
push ecx
call near ptr sscanf
add esp, 018h
mov edi, offset aFx_info_emrate_
lea esi, [esp + 018h]
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5c0c53
push 01001h
jmp near ptr loc_5c163b
loc_5c0c53:
mov edi, offset aFx_info_emsize_
lea esi, [esp + 018h]
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5c0c71
push 01004h
jmp near ptr loc_5c163b
loc_5c0c71:
mov edi, offset aFx_info_emspeed
lea esi, [esp + 018h]
mov ecx, 016h
xor edx, edx
repe cmpsb
jne short loc_5c0c8f
push 01008h
jmp near ptr loc_5c163b
loc_5c0c8f:
mov edi, offset aFx_info_emdir_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c0cad
push 01010h
jmp near ptr loc_5c163b
loc_5c0cad:
mov edi, offset aFx_info_emangle
lea esi, [esp + 018h]
mov ecx, 016h
xor edx, edx
repe cmpsb
jne short loc_5c0ccb
push 01020h
jmp near ptr loc_5c163b
loc_5c0ccb:
mov edi, offset aFx_info_emlife_
lea esi, [esp + 018h]
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5c0ce9
push 01040h
jmp near ptr loc_5c163b
loc_5c0ce9:
mov edi, offset aFx_info_empos_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c0d07
push 01080h
jmp near ptr loc_5c163b
loc_5c0d07:
mov edi, offset aFx_info_emweath
lea esi, [esp + 018h]
mov ecx, 018h
xor edx, edx
repe cmpsb
jne short loc_5c0d25
push 01100h
jmp near ptr loc_5c163b
loc_5c0d25:
mov edi, offset aFx_info_emrotat
lea esi, [esp + 018h]
mov ecx, 019h
xor edx, edx
repe cmpsb
jne short loc_5c0d43
push 01200h
jmp near ptr loc_5c163b
loc_5c0d43:
mov edi, offset aFx_info_noise_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c0da7
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0d9d
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0d9d:
push 02001h
jmp near ptr loc_5c163b
loc_5c0da7:
mov edi, offset aFx_info_force_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c0e0b
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0e01
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0e01:
push 02002h
jmp near ptr loc_5c163b
loc_5c0e0b:
mov edi, offset aFx_info_frictio
lea esi, [esp + 018h]
mov ecx, 017h
xor edx, edx
repe cmpsb
jne short loc_5c0e6f
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0e65
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0e65:
push 02004h
jmp near ptr loc_5c163b
loc_5c0e6f:
mov edi, offset aFx_info_attract
lea esi, [esp + 018h]
mov ecx, 018h
xor edx, edx
repe cmpsb
jne short loc_5c0ed3
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0ec9
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0ec9:
push 02008h
jmp near ptr loc_5c163b
loc_5c0ed3:
mov edi, offset aFx_info_attra_0
lea esi, [esp + 018h]
mov ecx, 01Ah
xor edx, edx
repe cmpsb
jne short loc_5c0f37
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0f2d
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0f2d:
push 02010h
jmp near ptr loc_5c163b
loc_5c0f37:
mov edi, offset aFx_info_groundc
lea esi, [esp + 018h]
mov ecx, 01Ch
xor edx, edx
repe cmpsb
jne short loc_5c0f9b
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0f91
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0f91:
push 02020h
jmp near ptr loc_5c163b
loc_5c0f9b:
mov edi, offset aFx_info_wind_da
lea esi, [esp + 018h]
mov ecx, 013h
xor edx, edx
repe cmpsb
jne short loc_5c0fff
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c0ff5
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c0ff5:
push 02040h
jmp near ptr loc_5c163b
loc_5c0fff:
mov edi, offset aFx_info_jitter_
lea esi, [esp + 018h]
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5c1063
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1059
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1059:
push 02080h
jmp near ptr loc_5c163b
loc_5c1063:
mov edi, offset aFx_info_rotspee
lea esi, [esp + 018h]
mov ecx, 017h
xor edx, edx
repe cmpsb
jne short loc_5c10c7
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c10bd
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c10bd:
push 02100h
jmp near ptr loc_5c163b
loc_5c10c7:
mov edi, offset aFx_info_float_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c112b
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1121
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1121:
push 02200h
jmp near ptr loc_5c163b
loc_5c112b:
mov edi, offset aFx_info_underwa
lea esi, [esp + 018h]
mov ecx, 019h
xor edx, edx
repe cmpsb
jne short loc_5c118f
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1185
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1185:
push 02400h
jmp near ptr loc_5c163b
loc_5c118f:
mov edi, offset aFx_info_colour_
lea esi, [esp + 018h]
mov ecx, 015h
xor edx, edx
repe cmpsb
jne short loc_5c11f3
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c11e9
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c11e9:
push 04001h
jmp near ptr loc_5c163b
loc_5c11f3:
mov edi, offset aFx_info_size_da
lea esi, [esp + 018h]
mov ecx, 013h
xor edx, edx
repe cmpsb
jne short loc_5c1257
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c124d
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c124d:
push 04002h
jmp near ptr loc_5c163b
loc_5c1257:
mov edi, offset aFx_info_spriter
lea esi, [esp + 018h]
mov ecx, 019h
xor edx, edx
repe cmpsb
jne short loc_5c12bb
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c12b1
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c12b1:
push 04004h
jmp near ptr loc_5c163b
loc_5c12bb:
mov edi, offset aFx_info_heathaz
lea esi, [esp + 018h]
mov ecx, 017h
xor edx, edx
repe cmpsb
jne short loc_5c131f
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1315
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1315:
push 04008h
jmp near ptr loc_5c163b
loc_5c131f:
mov edi, offset aFx_info_trail_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne short loc_5c1383
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1379
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1379:
push 04010h
jmp near ptr loc_5c163b
loc_5c1383:
mov edi, offset aFx_info_flat_da
lea esi, [esp + 018h]
mov ecx, 013h
xor edx, edx
repe cmpsb
jne short loc_5c13e7
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c13dd
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c13dd:
push 04020h
jmp near ptr loc_5c163b
loc_5c13e7:
mov edi, offset aFx_info_dir_dat
lea esi, [esp + 018h]
mov ecx, 012h
xor edx, edx
repe cmpsb
jne short loc_5c144b
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1441
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1441:
push 04040h
jmp near ptr loc_5c163b
loc_5c144b:
mov edi, offset aFx_info_animtex
lea esi, [esp + 018h]
mov ecx, 016h
xor edx, edx
repe cmpsb
jne short loc_5c14af
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c14a5
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c14a5:
push 04080h
jmp near ptr loc_5c163b
loc_5c14af:
mov edi, offset aFx_info_colourr
lea esi, [esp + 018h]
mov ecx, 01Ah
xor edx, edx
repe cmpsb
jne short loc_5c1513
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1509
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1509:
push 04100h
jmp near ptr loc_5c163b
loc_5c1513:
mov edi, offset aFx_info_selflit
lea esi, [esp + 018h]
mov ecx, 016h
xor edx, edx
repe cmpsb
jne short loc_5c1577
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c156d
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c156d:
push 04200h
jmp near ptr loc_5c163b
loc_5c1577:
mov edi, offset aFx_info_colourb
lea esi, [esp + 018h]
mov ecx, 01Bh
xor edx, edx
repe cmpsb
jne short loc_5c15d8
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c15d1
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c15d1:
push 04400h
jmp short loc_5c163b
loc_5c15d8:
mov edi, offset aFx_info_smoke_d
lea esi, [esp + 018h]
mov ecx, 014h
xor edx, edx
repe cmpsb
jne near ptr loc_5c1676
fild dword ptr [esp + 01A0h]
fcomp qword ptr ds:[unk_86b1d0]
fnstsw ax
test ah, 1
jne short loc_5c1636
push 0100h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 0ACh]
push offset aSD_0
push eax
call near ptr sscanf
add esp, 01Ch
loc_5c1636:
push 08001h
loc_5c163b:
mov ecx, ebp
call near ptr _ZN15FxInfoManager_c9AddFxInfoEi
mov edx, dword ptr [ebp + 4]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esp + 01A0h]
mov edx, dword ptr [ecx]
push eax
push ebx
call dword ptr [edx + 4]
lea ecx, [esp + 098h]
push 0100h
push ecx
push ebx
call near ptr _Z8ReadLineiPci
add esp, 0Ch
loc_5c1676:
mov edx, dword ptr [ebp + 4]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + eax*4]
mov dl, byte ptr [esp + 014h]
mov byte ptr [ecx + 6], dl
mov ecx, dword ptr [ebp + 4]
mov edx, dword ptr [ecx + eax*4]
mov cx, word ptr [edx + 4]
test ch, 010h
jne short loc_5c16b4
test ch, 020h
je short loc_5c16a6
cmp byte ptr [ebp + 8], 0FFh
jne short loc_5c16b4
mov byte ptr [ebp + 8], al
jmp short loc_5c16b4
loc_5c16a6:
test ch, 0C0h
je short loc_5c16b4
cmp byte ptr [ebp + 9], 0FFh
jne short loc_5c16b4
mov byte ptr [ebp + 9], al
loc_5c16b4:
mov ecx, dword ptr [ebp]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5c0c00
pop edi
pop esi
loc_5c16c6:
cmp byte ptr [ebp + 9], 0FFh
jne short loc_5c16d2
mov al, byte ptr [ebp]
mov byte ptr [ebp + 9], al
loc_5c16d2:
cmp byte ptr [ebp + 8], 0FFh
jne short loc_5c16de
mov cl, byte ptr [ebp + 9]
mov byte ptr [ebp + 8], cl
loc_5c16de:
pop ebp
pop ebx
add esp, 0188h
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
