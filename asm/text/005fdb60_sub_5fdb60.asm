.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c20:byte
public sub_5fdb60
public loc_5fdb9a
public loc_5fdba7
public loc_5fdbab
public loc_5fdbc5
public loc_5fdbdf
public loc_5fdbf9
public loc_5fdbfb
.text segment byte public use32 'CODE'
sub_5fdb60:
fld dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
fmul dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push esi
mov esi, 1
fld st(0)
fstp dword ptr [edx]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 018h]
fst dword ptr [esp + 0Ch]
fstp dword ptr [edx + 4]
fld st(0)
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_5fdb9a
mov eax, dword ptr [ecx]
fstp st(0)
jmp short loc_5fdba7
loc_5fdb9a:
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_5fdbab
mov eax, dword ptr [ecx + 4]
loc_5fdba7:
mov dword ptr [edx], eax
xor esi, esi
loc_5fdbab:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5fdbc5
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 4], ecx
xor eax, eax
pop esi
ret 014h
loc_5fdbc5:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 5
jp short loc_5fdbdf
mov eax, dword ptr [ecx + 010h]
mov dword ptr [edx + 4], eax
xor eax, eax
pop esi
ret 014h
loc_5fdbdf:
test esi, esi
je short loc_5fdbf9
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
mov eax, 2
je short loc_5fdbfb
loc_5fdbf9:
mov eax, esi
loc_5fdbfb:
pop esi
ret 014h
db 090h
.text ends
end
