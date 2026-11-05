.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_5f1670:near
extern sub_5f1fa0:near
public sub_5f3730
public loc_5f3744
public loc_5f3747
public loc_5f378a
public loc_5f37af
public loc_5f37b2
public loc_5f3801
public loc_5f3833
public loc_5f385d
.text segment byte public use32 'CODE'
sub_5f3730:
sub esp, 074h
push esi
mov esi, dword ptr [esp + 07Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5f3744
add eax, 030h
jmp short loc_5f3747
loc_5f3744:
lea eax, [esi + 4]
loc_5f3747:
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 080h]
push edi
lea ecx, [esp + 04Ch]
push ecx
push edx
mov edi, eax
push edi
mov dword ptr [esp + 014h], eax
call near ptr sub_5f1fa0
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 060h]
push edx
push edi
call near ptr sub_5f1670
mov eax, dword ptr [esi + 014h]
add esp, 01Ch
test eax, eax
pop edi
lea ecx, [eax + 030h]
jne short loc_5f378a
lea ecx, [esi + 4]
loc_5f378a:
test eax, eax
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + 0Ch]
je short loc_5f37af
add eax, 030h
jmp short loc_5f37b2
loc_5f37af:
lea eax, [esi + 4]
loc_5f37b2:
fld dword ptr [esp + 040h]
pop esi
fmul dword ptr [eax + 4]
fld dword ptr [esp + 040h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [esp + 010h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5f3801
mov ecx, dword ptr [esp + 020h]
fstp st(0)
mov eax, dword ptr [esp + 080h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
add esp, 074h
ret
loc_5f3801:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5f3833
mov eax, dword ptr [esp + 038h]
fstp st(0)
mov edx, dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
add esp, 074h
ret
loc_5f3833:
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_5f385d
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 080h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
add esp, 074h
ret
loc_5f385d:
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 080h]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
add esp, 074h
ret
db 090h,090h,090h,090h
.text ends
end
