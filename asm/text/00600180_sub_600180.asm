.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_863a3c:byte
public sub_600180
public loc_6001aa
public loc_6001d3
public loc_6001f0
public loc_60020d
public loc_60022a
public loc_600247
public loc_600264
public loc_600287
public loc_6002aa
public loc_6002cd
public loc_6002e8
.text segment byte public use32 'CODE'
sub_600180:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx], 0
mov dword ptr [esi], 0
mov eax, dword ptr [ecx + 028h]
test eax, eax
je short loc_6001aa
mov eax, dword ptr [ecx + 050h]
mov dword ptr [edx], eax
mov ecx, dword ptr [ecx + 028h]
mov dword ptr [esi], ecx
pop esi
ret 8
loc_6001aa:
fld dword ptr ds:[unk_863a3c]
fld dword ptr [ecx + 068h]
fcomp dword ptr ds:[unk_863a3c]
fnstsw ax
test ah, 5
jp short loc_6001d3
mov eax, dword ptr [ecx + 040h]
test eax, eax
je short loc_6001d3
fstp st(0)
fld dword ptr [ecx + 068h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 018h]
mov dword ptr [esi], eax
loc_6001d3:
fcom dword ptr [ecx + 06Ch]
fnstsw ax
test ah, 041h
jne short loc_6001f0
mov eax, dword ptr [ecx + 044h]
test eax, eax
je short loc_6001f0
fstp st(0)
fld dword ptr [ecx + 06Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 01Ch]
mov dword ptr [esi], eax
loc_6001f0:
fcom dword ptr [ecx + 070h]
fnstsw ax
test ah, 041h
jne short loc_60020d
mov eax, dword ptr [ecx + 048h]
test eax, eax
je short loc_60020d
fstp st(0)
fld dword ptr [ecx + 070h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 020h]
mov dword ptr [esi], eax
loc_60020d:
fcom dword ptr [ecx + 074h]
fnstsw ax
test ah, 041h
jne short loc_60022a
mov eax, dword ptr [ecx + 04Ch]
test eax, eax
je short loc_60022a
fstp st(0)
fld dword ptr [ecx + 074h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 024h]
mov dword ptr [esi], eax
loc_60022a:
fcom dword ptr [ecx + 078h]
fnstsw ax
test ah, 041h
jne short loc_600247
mov eax, dword ptr [ecx + 050h]
test eax, eax
je short loc_600247
fstp st(0)
fld dword ptr [ecx + 078h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 028h]
mov dword ptr [esi], eax
loc_600247:
fcom dword ptr [ecx + 07Ch]
fnstsw ax
test ah, 041h
jne short loc_600264
mov eax, dword ptr [ecx + 054h]
test eax, eax
je short loc_600264
fstp st(0)
fld dword ptr [ecx + 07Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 02Ch]
mov dword ptr [esi], eax
loc_600264:
fcom dword ptr [ecx + 080h]
fnstsw ax
test ah, 041h
jne short loc_600287
mov eax, dword ptr [ecx + 058h]
test eax, eax
je short loc_600287
fstp st(0)
fld dword ptr [ecx + 080h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 030h]
mov dword ptr [esi], eax
loc_600287:
fcom dword ptr [ecx + 084h]
fnstsw ax
test ah, 041h
jne short loc_6002aa
mov eax, dword ptr [ecx + 05Ch]
test eax, eax
je short loc_6002aa
fstp st(0)
fld dword ptr [ecx + 084h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 034h]
mov dword ptr [esi], eax
loc_6002aa:
fcom dword ptr [ecx + 088h]
fnstsw ax
test ah, 041h
jne short loc_6002cd
mov eax, dword ptr [ecx + 060h]
test eax, eax
je short loc_6002cd
fstp st(0)
fld dword ptr [ecx + 088h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 038h]
mov dword ptr [esi], eax
loc_6002cd:
fcomp dword ptr [ecx + 08Ch]
fnstsw ax
test ah, 041h
jne short loc_6002e8
mov eax, dword ptr [ecx + 064h]
test eax, eax
je short loc_6002e8
mov dword ptr [edx], eax
mov ecx, dword ptr [ecx + 03Ch]
mov dword ptr [esi], ecx
loc_6002e8:
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
