.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _ZN10CColourSet11InterpolateEPS_S0_ffb
public loc_55fba2
.text segment byte public use32 'CODE'
_ZN10CColourSet11InterpolateEPS_S0_ffb:
mov al, byte ptr [esp + 014h]
test al, al
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
jne near ptr loc_55fba2
movzx eax, word ptr [ebx + 024h]
movzx ecx, word ptr [edi + 024h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 024h], ax
movzx edx, word ptr [ebx + 026h]
movzx eax, word ptr [edi + 026h]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 026h], ax
movzx ecx, word ptr [ebx + 028h]
movzx edx, word ptr [edi + 028h]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 028h], ax
movzx eax, word ptr [ebx + 02Ah]
movzx ecx, word ptr [edi + 02Ah]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 02Ah], ax
movzx edx, word ptr [ebx + 02Ch]
movzx eax, word ptr [edi + 02Ch]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 02Ch], ax
movzx ecx, word ptr [ebx + 02Eh]
movzx edx, word ptr [edi + 02Eh]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 02Eh], ax
movzx eax, word ptr [ebx + 030h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
movzx ecx, word ptr [edi + 030h]
fmul dword ptr [esp + 018h]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 030h], ax
movzx edx, word ptr [ebx + 032h]
movzx eax, word ptr [edi + 032h]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 032h], ax
movzx ecx, word ptr [ebx + 034h]
movzx edx, word ptr [edi + 034h]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 034h], ax
movzx eax, word ptr [ebx + 036h]
movzx ecx, word ptr [edi + 036h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 036h], ax
movzx edx, word ptr [ebx + 038h]
movzx eax, word ptr [edi + 038h]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 038h], ax
movzx ecx, word ptr [ebx + 03Ah]
movzx edx, word ptr [edi + 03Ah]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov word ptr [esi + 03Ah], ax
fmul dword ptr [ebx + 03Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 03Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 03Ch]
movzx eax, word ptr [ebx + 05Ch]
movzx ecx, word ptr [edi + 05Ch]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 05Ch], ax
movzx edx, word ptr [ebx + 05Eh]
movzx eax, word ptr [edi + 05Eh]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 05Eh], ax
movzx ecx, word ptr [ebx + 060h]
movzx edx, word ptr [edi + 060h]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 060h], ax
movzx eax, word ptr [ebx + 062h]
movzx ecx, word ptr [edi + 062h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 062h], ax
movzx edx, word ptr [ebx + 064h]
movzx eax, word ptr [edi + 064h]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 064h], ax
movzx ecx, word ptr [ebx + 066h]
movzx edx, word ptr [edi + 066h]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 066h], ax
loc_55fba2:
fld dword ptr [esp + 018h]
fmul dword ptr [ebx]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 0Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 0Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fstp dword ptr [esi + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 040h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 040h]
faddp st(1), st(0)
fstp dword ptr [esi + 040h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 044h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 044h]
faddp st(1), st(0)
fstp dword ptr [esi + 044h]
movsx eax, word ptr [ebx + 048h]
movsx ecx, word ptr [edi + 048h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 048h], ax
movsx edx, word ptr [ebx + 04Ah]
movsx eax, word ptr [edi + 04Ah]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov word ptr [esi + 04Ah], ax
movsx ecx, word ptr [ebx + 04Ch]
movsx edx, word ptr [edi + 04Ch]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov word ptr [esi + 04Ch], ax
fmul dword ptr [ebx + 050h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 050h]
faddp st(1), st(0)
fstp dword ptr [esi + 050h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 054h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 054h]
faddp st(1), st(0)
fstp dword ptr [esi + 054h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 078h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 078h]
faddp st(1), st(0)
fstp dword ptr [esi + 078h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 07Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 07Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 07Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 080h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 080h]
faddp st(1), st(0)
fstp dword ptr [esi + 080h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 084h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 084h]
faddp st(1), st(0)
fstp dword ptr [esi + 084h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 088h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 088h]
faddp st(1), st(0)
fstp dword ptr [esi + 088h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 08Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 08Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 08Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 090h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 090h]
faddp st(1), st(0)
fstp dword ptr [esi + 090h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 094h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 094h]
faddp st(1), st(0)
fstp dword ptr [esi + 094h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 058h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 058h]
faddp st(1), st(0)
fstp dword ptr [esi + 058h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 098h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 098h]
faddp st(1), st(0)
fstp dword ptr [esi + 098h]
fild dword ptr [ebx + 09Ch]
fmul dword ptr [esp + 018h]
fild dword ptr [edi + 09Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi + 09Ch], eax
movzx eax, word ptr [ebx + 0A0h]
movzx ecx, word ptr [edi + 0A0h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr [esp + 018h]
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov word ptr [esi + 0A0h], ax
fmul dword ptr [ebx + 0A4h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 0A4h]
faddp st(1), st(0)
fstp dword ptr [esi + 0A4h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 0A8h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 0A8h]
faddp st(1), st(0)
fstp dword ptr [esi + 0A8h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 068h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 068h]
faddp st(1), st(0)
fstp dword ptr [esi + 068h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 06Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 06Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 06Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 070h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 070h]
faddp st(1), st(0)
fstp dword ptr [esi + 070h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 074h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 074h]
pop edi
faddp st(1), st(0)
fstp dword ptr [esi + 074h]
pop esi
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h
.text ends
end
