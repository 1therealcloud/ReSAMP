.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_:near
extern fOne:byte
public sub_6e73a0
.text segment byte public use32 'CODE'
sub_6e73a0:
sub esp, 02Ch
mov eax, dword ptr [esp + 034h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
mov edi, dword ptr [esp + 048h]
mov ecx, esi
sub ecx, eax
mov dword ptr [esp + 040h], ecx
fild dword ptr [esp + 040h]
mov edx, edi
sub edx, eax
mov dword ptr [esp + 040h], edx
fidiv dword ptr [esp + 040h]
sub esp, 010h
mov ecx, esp
xor bl, bl
mov byte ptr [esp + 038h], bl
mov byte ptr [esp + 039h], bl
sub esp, 010h
mov byte ptr [esp + 058h], bl
mov byte ptr [esp + 059h], bl
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld dword ptr [esp + 094h]
fmul st(0), st(1)
fld dword ptr [esp + 0A4h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 060h]
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
fld dword ptr [esp + 098h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fld dword ptr [esp + 0A8h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 064h]
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
fld dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], edx
fmul st(0), st(1)
fld dword ptr [esp + 0ACh]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 068h]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
fld dword ptr [esp + 074h]
mov dword ptr [ecx + 8], edx
fmul st(0), st(1)
mov edx, dword ptr [esp + 048h]
fld dword ptr [esp + 084h]
mov dword ptr [ecx + 0Ch], edx
fmul st(0), st(3)
mov edx, dword ptr [esp + 094h]
mov ecx, esp
mov dword ptr [ecx], edx
faddp st(1), st(0)
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 09Ch]
fst dword ptr [esp + 030h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 078h]
fmul st(0), st(1)
fld dword ptr [esp + 088h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 034h]
fstp dword ptr [esp + 050h]
fmul dword ptr [esp + 07Ch]
fld dword ptr [esp + 08Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 038h]
fstp st(1)
fstp dword ptr [esp + 054h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 070h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 084h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 08Ch]
push ebp
push ecx
push esi
push eax
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 094h]
mov ecx, dword ptr [esp + 098h]
mov dword ptr [esp + 0C4h], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [esp + 0A4h], edx
mov dword ptr [esp + 0C8h], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [esp + 0CCh], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esp + 0A8h], eax
mov eax, dword ptr [esp + 0D4h]
mov dword ptr [esp + 0ACh], ecx
mov ecx, dword ptr [esp + 0D8h]
add esp, 040h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 088h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 084h]
mov byte ptr [esp + 0A0h], bl
mov byte ptr [esp + 0A1h], bl
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 088h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 088h]
sub esp, 010h
mov edx, esp
mov byte ptr [esp + 0A0h], bl
mov byte ptr [esp + 0A1h], bl
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 08Ch]
push ebp
push edx
push edi
push esi
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
