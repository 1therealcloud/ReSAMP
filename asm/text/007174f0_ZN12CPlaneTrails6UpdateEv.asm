.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlaneTrail13RegisterPointE7CVector:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff:near
extern unk_858c54:byte
extern unk_8631c4:byte
extern unk_8631f0:byte
extern unk_866fc4:byte
extern unk_871a88:byte
extern unk_871a8c:byte
extern unk_872890:byte
extern unk_872894:byte
extern unk_c713a8:byte
extern unk_c714a8:byte
extern unk_c715a8:byte
public _ZN12CPlaneTrails6UpdateEv
public loc_717515
public loc_71757c
public loc_7175cd
public loc_7175e1
public loc_7175ed
public loc_717606
public loc_717667
public loc_7176c4
public loc_7176d8
public loc_7176e4
public loc_7176fd
public loc_71775e
public loc_7177c0
public loc_7177d4
.text segment byte public use32 'CODE'
_ZN12CPlaneTrails6UpdateEv:
sub esp, 01Ch
push ebx
push esi
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, esi
and eax, 01FFFFh
test eax, eax
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push edi
jge short loc_717515
fadd dword ptr ds:[unk_858c54]
loc_717515:
fmul dword ptr ds:[unk_8631c4]
sub esp, 0Ch
mov edi, esp
mov dword ptr [esp + 030h], 044098000h
fld st(0)
mov edx, dword ptr [esp + 030h]
fsin
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_872894]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edi], eax
fcos
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_871a88]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 020h], ecx
mov ecx, offset unk_c713a8
mov dword ptr [edi + 8], edx
call near ptr _ZN11CPlaneTrail13RegisterPointE7CVector
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
cmp bl, 016h
ja short loc_71757c
cmp bl, 7
jae short loc_7175ed
loc_71757c:
test esi, 0200h
push 0
je short loc_7175cd
push 0
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 044FA0000h
push 040A00000h
lea ecx, [esp + 048h]
push ecx
push 0FFh
push 0
push 0
push 0FFh
push 0
push 065h
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
jmp short loc_7175e1
loc_7175cd:
push 044FA0000h
lea edx, [esp + 018h]
push edx
push 065h
call near ptr _ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff
add esp, 010h
loc_7175e1:
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_7175ed:
mov eax, esi
and eax, 01FFFFh
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_717606
fadd dword ptr ds:[unk_858c54]
loc_717606:
fmul dword ptr ds:[unk_8631c4]
sub esp, 0Ch
mov edi, esp
mov dword ptr [esp + 030h], 043FA0000h
fld st(0)
mov edx, dword ptr [esp + 030h]
fsin
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_8631f0]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edi], eax
fcos
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_872890]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 020h], ecx
mov ecx, offset unk_c714a8
mov dword ptr [edi + 8], edx
call near ptr _ZN11CPlaneTrail13RegisterPointE7CVector
cmp bl, 015h
ja short loc_717667
cmp bl, 7
jae short loc_7176e4
loc_717667:
add esi, 015Eh
test esi, 0200h
push 0
je short loc_7176c4
push 0
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 044FA0000h
push 040A00000h
lea ecx, [esp + 048h]
push ecx
push 0FFh
push 080h
push 0FFh
push 0FFh
push 0
push 066h
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
jmp short loc_7176d8
loc_7176c4:
push 044FA0000h
lea edx, [esp + 018h]
push edx
push 066h
call near ptr _ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff
add esp, 010h
loc_7176d8:
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_7176e4:
mov eax, esi
and eax, 01FFFFh
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_7176fd
fadd dword ptr ds:[unk_858c54]
loc_7176fd:
fmul dword ptr ds:[unk_8631c4]
sub esp, 0Ch
mov edi, esp
mov dword ptr [esp + 030h], 044160000h
fld st(0)
mov edx, dword ptr [esp + 030h]
fcos
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_866fc4]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edi], eax
fsin
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_871a8c]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 020h], ecx
mov ecx, offset unk_c715a8
mov dword ptr [edi + 8], edx
call near ptr _ZN11CPlaneTrail13RegisterPointE7CVector
cmp bl, 014h
ja short loc_71775e
cmp bl, 6
jae short loc_7177d4
loc_71775e:
add esi, 0C8h
test esi, 0200h
push 0
je short loc_7177c0
push 0
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 044FA0000h
push 040A00000h
lea ecx, [esp + 048h]
push ecx
push 0FFh
push 0FFh
push 0FFh
push 0FFh
push 0
push 067h
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
pop edi
pop esi
pop ebx
add esp, 01Ch
ret
loc_7177c0:
push 044FA0000h
lea edx, [esp + 018h]
push edx
push 067h
call near ptr _ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff
add esp, 010h
loc_7177d4:
pop edi
pop esi
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
