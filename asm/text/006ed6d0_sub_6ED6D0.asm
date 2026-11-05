.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_:near
extern fOne:byte
public _sub_6ED6D0
.text segment byte public use32 'CODE'
_sub_6ED6D0:
sub esp, 02Ch
mov eax, dword ptr [esp + 03Ch]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
mov edi, dword ptr [esp + 050h]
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
fld dword ptr [esp + 084h]
fmul st(0), st(1)
fld dword ptr [esp + 0A4h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 060h]
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
fld dword ptr [esp + 088h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fld dword ptr [esp + 0A8h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 06Ch]
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
fld dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], edx
fmul st(0), st(1)
fld dword ptr [esp + 0ACh]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
fld dword ptr [esp + 074h]
mov dword ptr [ecx + 8], edx
fmul st(0), st(1)
mov edx, dword ptr [esp + 048h]
fld dword ptr [esp + 094h]
mov dword ptr [ecx + 0Ch], edx
fmul st(0), st(3)
mov ecx, esp
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
fld dword ptr [esp + 078h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fld dword ptr [esp + 098h]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 034h]
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], edx
fmul dword ptr [esp + 07Ch]
fld dword ptr [esp + 09Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 038h]
fstp st(1)
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 058h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 084h]
mov ebp, dword ptr [esp + 068h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 084h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 09Ch]
push esi
push eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0A8h]
push ebp
push eax
mov dword ptr [ecx + 0Ch], edx
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [esp + 0B4h], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esp + 0A4h], ecx
mov dword ptr [esp + 0B8h], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [esp + 0BCh], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [esp + 0A8h], edx
mov edx, dword ptr [esp + 0D4h]
mov dword ptr [esp + 0ACh], eax
mov eax, dword ptr [esp + 0D8h]
add esp, 040h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 088h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 088h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 084h]
mov byte ptr [esp + 0A0h], bl
mov byte ptr [esp + 0A1h], bl
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 088h]
sub esp, 010h
mov ecx, esp
mov byte ptr [esp + 0A0h], bl
mov byte ptr [esp + 0A1h], bl
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
push edi
mov dword ptr [ecx + 8], edx
push esi
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 08Ch]
push ebp
push ecx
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
