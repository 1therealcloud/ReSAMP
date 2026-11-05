.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6e5280:near
extern sub_6e73a0:near
extern sub_6ea9f0:near
extern sub_6eb810:near
extern sub_6ebec0:near
extern unk_c1f950:byte
extern unk_c1f954:byte
extern unk_c1f958:byte
extern unk_c1f95c:byte
public _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
public loc_6ec5ed
public loc_6ec5f5
public loc_6ec64c
public loc_6ec705
public loc_6ec9e9
public loc_6ecccd
public loc_6ecd79
public loc_6ece3c
.text segment byte public use32 'CODE'
_ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_:
sub esp, 020h
push ebx
push ebp
mov ebp, dword ptr [esp + 038h]
push esi
mov esi, dword ptr [esp + 038h]
cmp esi, ebp
push edi
jge short loc_6ec5ed
mov dword ptr [esp + 040h], esi
mov dword ptr [esp + 03Ch], ebp
jmp short loc_6ec5f5
loc_6ec5ed:
mov dword ptr [esp + 040h], ebp
mov dword ptr [esp + 03Ch], esi
loc_6ec5f5:
mov edi, dword ptr [esp + 034h]
cmp edi, dword ptr ds:[unk_c1f958]
mov ebx, dword ptr [esp + 038h]
jge near ptr loc_6ece3c
cmp ebx, dword ptr ds:[unk_c1f95c]
jle near ptr loc_6ece3c
mov ecx, dword ptr ds:[unk_c1f950]
cmp dword ptr [esp + 040h], ecx
jge near ptr loc_6ecd79
mov eax, dword ptr ds:[unk_c1f954]
cmp dword ptr [esp + 03Ch], eax
jle near ptr loc_6ecd79
mov edx, dword ptr ds:[unk_c1f958]
cmp ebx, edx
jg short loc_6ec64c
mov edx, dword ptr ds:[unk_c1f95c]
cmp edi, edx
jge near ptr loc_6ec705
loc_6ec64c:
mov ecx, dword ptr [esp + 074h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 074h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 074h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 074h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 088h]
push ebp
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 090h]
push esi
push ebx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 09Ch]
push edi
push edx
mov dword ptr [eax + 0Ch], ecx
call near ptr sub_6e73a0
add esp, 054h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ec705:
cmp dword ptr [esp + 040h], eax
jge near ptr loc_6ec9e9
mov dword ptr [esp + 034h], eax
sub eax, esi
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
mov edx, ebp
sub edx, esi
mov dword ptr [esp + 03Ch], edx
fidiv dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 074h]
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 07Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 064h], eax
add esp, 028h
push edx
mov edx, dword ptr [esp + 06Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 05Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 064h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 04Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 04Ch]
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
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr ds:[unk_c1f954]
push ecx
push esi
push ebx
push edi
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov edx, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 0C4h]
add esp, 050h
push edx
mov edx, dword ptr [esp + 07Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 06Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 068h]
add esp, 028h
push ecx
mov ecx, dword ptr [esp + 06Ch]
mov esi, eax
mov eax, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 05Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 034h]
push edx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 09Ch]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 074h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esi]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esi + 0Ch]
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
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 074h]
push ebp
push ecx
push ebx
push edi
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ec9e9:
cmp dword ptr [esp + 03Ch], ecx
jle near ptr loc_6ecccd
mov dword ptr [esp + 034h], ecx
sub ecx, esi
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov edx, ebp
sub edx, esi
mov dword ptr [esp + 03Ch], edx
fidiv dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 074h]
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 07Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 044h]
push ecx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 064h], eax
add esp, 028h
push edx
mov edx, dword ptr [esp + 06Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 05Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 034h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 064h]
mov edx, dword ptr [edx]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 04Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 04Ch]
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
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr ds:[unk_c1f950]
push ecx
push esi
push ebx
push edi
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
mov edx, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 0C4h]
add esp, 050h
push edx
mov edx, dword ptr [esp + 07Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 06Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 044h]
push eax
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 068h]
add esp, 028h
push ecx
mov ecx, dword ptr [esp + 06Ch]
mov esi, eax
mov eax, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 05Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 034h]
push edx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 09Ch]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 074h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esi]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esi + 0Ch]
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
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 074h]
push ebp
push ecx
push ebx
push edi
call near ptr _ZN11CWaterLevel20RenderWaterRectangleEiiii7CRenParS0_S0_S0_
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ecccd:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
push ebp
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
push esi
mov dword ptr [edx + 8], eax
push ebx
push edi
mov dword ptr [edx + 0Ch], ecx
call near ptr sub_6eb810
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ecd79:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 078h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 08Ch]
push ebp
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
push esi
mov dword ptr [edx + 8], eax
push ebx
push edi
mov dword ptr [edx + 0Ch], ecx
call near ptr sub_6ebec0
mov edx, dword ptr [esp + 08Ch]
mov eax, dword ptr [esp + 090h]
push edx
push ebx
push eax
push edi
call near ptr sub_6ea9f0
add esp, 060h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ece3c:
mov edx, dword ptr [esp + 074h]
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
push ebp
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
push esi
mov dword ptr [ecx + 8], edx
push ebx
push edi
mov dword ptr [ecx + 0Ch], eax
call near ptr sub_6ebec0
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 090h]
push ecx
push ebx
push edx
push edi
call near ptr sub_6ea9f0
add esp, 060h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h
.text ends
end
