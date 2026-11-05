.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern __ftol2:near
extern aDDDFFFFDDDDFD:byte
extern nullsub_12:near
extern nullsub_15:near
extern sscanf:near
extern unk_858b48:byte
public _ZN11CFileLoader15LoadCarPathNodeEPKciib
public loc_5b44ad
.text segment byte public use32 'CODE'
_ZN11CFileLoader15LoadCarPathNodeEPKciib:
sub esp, 034h
push esi
lea eax, [esp + 4]
push eax
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 014h]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 05Ch]
push ecx
mov ecx, dword ptr [esp + 068h]
lea edx, [esp + 058h]
push edx
lea eax, [esp + 060h]
push eax
push offset aDDDFFFFDDDDFD
push ecx
mov dword ptr [esp + 044h], 03F800000h
mov dword ptr [esp + 040h], 0
call near ptr sscanf
fld dword ptr [esp + 044h]
mov esi, dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858b48]
mov edx, dword ptr [esp + 040h]
add esp, 03Ch
cmp esi, -1
push edx
jne near ptr loc_5b44ad
push 0
call near ptr __ftol2
fld dword ptr [esp + 028h]
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 054h]
push eax
mov eax, dword ptr [esp + 01Ch]
mov ecx, eax
shr ecx, 1
and ecx, 0FFFFFF01h
push ecx
mov ecx, eax
push edx
mov edx, dword ptr [esp + 02Ch]
shr ecx, 2
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esp + 038h]
and eax, 0FFFFFF01h
push eax
mov eax, dword ptr [esp + 038h]
push edx
push eax
push ecx
call near ptr __ftol2
movsx edx, ax
mov dword ptr [esp + 06Ch], edx
sub esp, 0Ch
fild dword ptr [esp + 078h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 05Ch]
call near ptr __ftol2
movsx eax, ax
mov dword ptr [esp + 078h], eax
fild dword ptr [esp + 078h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 060h]
call near ptr __ftol2
mov edx, dword ptr [esp + 064h]
movsx ecx, ax
mov eax, dword ptr [esp + 068h]
mov dword ptr [esp + 078h], ecx
mov ecx, dword ptr [esp + 07Ch]
fild dword ptr [esp + 078h]
fstp dword ptr [esp]
push edx
push eax
push ecx
mov ecx, offset ThePaths
call near ptr nullsub_15
pop esi
add esp, 034h
ret
loc_5b44ad:
call near ptr __ftol2
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 018h]
mov ecx, eax
shr ecx, 1
and ecx, 0FFFFFF01h
push ecx
mov ecx, eax
push edx
mov edx, dword ptr [esp + 028h]
shr ecx, 2
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esp + 034h]
and eax, 0FFFFFF01h
push eax
mov eax, dword ptr [esp + 034h]
push edx
push eax
push ecx
call near ptr __ftol2
fld dword ptr [esp + 04Ch]
push eax
call near ptr __ftol2
fld dword ptr [esp + 054h]
push eax
call near ptr __ftol2
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 074h]
push eax
mov eax, dword ptr [esp + 064h]
push edx
push eax
push ecx
push esi
mov ecx, offset ThePaths
call near ptr nullsub_12
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
