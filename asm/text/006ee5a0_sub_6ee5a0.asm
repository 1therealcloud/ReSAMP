.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_:near
extern _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_:near
extern sub_6e5280:near
public sub_6ee5a0
public loc_6eea48
public loc_6eed72
public loc_6ef1d7
public loc_6ef4f3
public loc_6ef626
.text segment byte public use32 'CODE'
sub_6ee5a0:
sub esp, 030h
mov ecx, dword ptr [esp + 034h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 048h]
push edi
mov edi, dword ptr [esp + 07Ch]
sub ecx, esi
mov dword ptr [esp + 04Ch], ecx
fild dword ptr [esp + 04Ch]
mov ebx, edi
sub ebx, esi
cmp esi, edi
mov dword ptr [esp + 07Ch], ebx
fidiv dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 078h]
mov ebp, dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
jge near ptr loc_6eed72
cmp ebp, eax
jne near ptr loc_6eea48
mov eax, ebp
mov ebp, dword ptr [esp + 060h]
sub eax, ebp
imul eax, ecx
cdq
idiv ebx
mov ecx, dword ptr [esp + 080h]
mov edx, dword ptr [esp + 084h]
mov ebx, eax
add ebx, ebp
mov ebp, dword ptr [esp + 04Ch]
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 080h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 034h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 078h]
add esp, 028h
push ebp
sub esp, 010h
mov dword ptr [esp + 060h], eax
mov eax, dword ptr [esp + 068h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 080h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 044h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 074h]
mov ecx, dword ptr [ecx]
add esp, 018h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 054h]
push edx
mov edx, dword ptr [esp + 07Ch]
push ebx
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
push esi
push ebx
mov dword ptr [ecx + 0Ch], eax
call near ptr _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
mov edx, dword ptr [esp + 0C8h]
mov eax, dword ptr [esp + 0CCh]
add esp, 048h
push ebp
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 080h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 044h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 084h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 034h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 078h]
mov edx, dword ptr [esp + 07Ch]
add esp, 028h
push ebp
mov dword ptr [esp + 080h], eax
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 080h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 054h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 074h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 08Ch]
mov edx, dword ptr [edx]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 09Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 084h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 084h]
push ecx
push esi
push ebx
push edx
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov ecx, dword ptr [esp + 0D0h]
mov edx, dword ptr [esp + 0D4h]
add esp, 050h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 080h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 054h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov ebp, dword ptr [esp + 084h]
sub esp, 010h
mov esi, eax
mov eax, dword ptr [esp + 09Ch]
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 088h]
push edi
push ecx
mov ecx, dword ptr [esi]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 06Ch]
push ecx
push ebx
sub esp, 010h
mov edx, esp
push ecx
mov ecx, dword ptr [esp + 08Ch]
push ecx
jmp near ptr loc_6ef626
loc_6eea48:
mov eax, dword ptr [esp + 060h]
sub eax, ebp
imul eax, ecx
cdq
idiv ebx
mov ecx, dword ptr [esp + 084h]
mov ebx, eax
mov eax, dword ptr [esp + 080h]
add ebx, ebp
mov ebp, dword ptr [esp + 04Ch]
push ebp
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 054h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 094h]
mov dword ptr [esp + 074h], eax
add esp, 028h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 074h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [eax]
push ebx
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 0Ch], eax
mov edx, dword ptr [esp + 078h]
mov eax, dword ptr [esp + 07Ch]
push esi
push ebx
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 088h]
push esi
push ecx
call near ptr _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [esp + 0CCh]
add esp, 048h
push ebp
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 080h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 054h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 0A8h]
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [esp + 074h], eax
add esp, 028h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 090h]
add esp, 028h
push ebp
sub esp, 010h
mov ecx, esp
mov dword ptr [esp + 090h], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 088h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 068h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 074h]
mov ecx, dword ptr [ecx]
add esp, 018h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 08Ch]
mov ecx, dword ptr [ecx]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 088h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 0A4h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [eax]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 084h]
push ecx
push esi
jmp near ptr loc_6ef4f3
loc_6eed72:
cmp ebp, eax
jne near ptr loc_6ef1d7
mov eax, ebp
mov ebp, dword ptr [esp + 060h]
sub eax, ebp
imul eax, ecx
cdq
idiv ebx
mov edx, dword ptr [esp + 080h]
mov ebx, eax
mov eax, dword ptr [esp + 084h]
add ebx, ebp
mov ebp, dword ptr [esp + 04Ch]
push ebp
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 080h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 054h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 07Ch]
add esp, 028h
push ebp
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 054h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 080h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 074h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 07Ch]
push ebx
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
push ecx
mov ecx, dword ptr [eax]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 8], ecx
push esi
push ebx
mov dword ptr [edx + 0Ch], eax
call near ptr _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
mov edx, dword ptr [esp + 098h]
mov eax, dword ptr [esp + 09Ch]
add esp, 048h
push ebp
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 080h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 054h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 084h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 080h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 0A8h]
mov edx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov dword ptr [esp + 080h], eax
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 034h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 074h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 060h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 09Ch]
mov edx, dword ptr [edx]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0ACh]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0ACh]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0ACh]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 084h]
push esi
push ecx
push ebx
push edx
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov ecx, dword ptr [esp + 0D0h]
mov edx, dword ptr [esp + 0D4h]
add esp, 050h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 080h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 054h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov ebp, dword ptr [esp + 084h]
sub esp, 010h
mov esi, eax
mov eax, dword ptr [esp + 09Ch]
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 088h]
push edi
push ecx
mov ecx, dword ptr [esi]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 06Ch]
push ecx
push ebx
sub esp, 010h
mov edx, esp
push ecx
mov ecx, dword ptr [esp + 08Ch]
push ecx
jmp near ptr loc_6ef626
loc_6ef1d7:
mov eax, dword ptr [esp + 060h]
sub eax, ebp
imul eax, ecx
cdq
idiv ebx
mov ecx, dword ptr [esp + 084h]
mov ebx, eax
mov eax, dword ptr [esp + 080h]
add ebx, ebp
mov ebp, dword ptr [esp + 04Ch]
push ebp
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 054h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 094h]
mov dword ptr [esp + 074h], eax
add esp, 028h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 074h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [eax]
push ebx
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 0Ch], eax
mov edx, dword ptr [esp + 078h]
mov eax, dword ptr [esp + 07Ch]
push esi
push ebx
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 088h]
push esi
push ecx
call near ptr _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
mov eax, dword ptr [esp + 0B0h]
mov ecx, dword ptr [esp + 0B4h]
add esp, 048h
push ebp
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 054h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 0A8h]
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [esp + 074h], eax
add esp, 028h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0A8h]
add esp, 028h
push ebp
sub esp, 010h
mov ecx, esp
mov dword ptr [esp + 090h], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 068h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 090h]
add esp, 018h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [ecx]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 06Ch]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 06Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 06Ch]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ecx]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [eax]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 084h]
push esi
push ecx
loc_6ef4f3:
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 0Ch], eax
mov edx, dword ptr [esp + 0A8h]
push edx
push ebx
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov ecx, dword ptr [esp + 0D0h]
mov edx, dword ptr [esp + 0D4h]
add esp, 050h
push ebp
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 080h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 054h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 028h
push ebp
mov ebp, dword ptr [esp + 084h]
sub esp, 010h
mov esi, eax
mov eax, dword ptr [esp + 09Ch]
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0ACh]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 088h]
push edi
push ecx
mov ecx, dword ptr [esi]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 088h]
push ecx
push edx
sub esp, 010h
mov edx, esp
push ecx
push ebx
loc_6ef626:
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 8], esi
mov dword ptr [edx + 0Ch], eax
call near ptr _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
add esp, 048h
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h
.text ends
end
