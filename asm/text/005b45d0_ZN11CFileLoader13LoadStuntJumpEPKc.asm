.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager6AddOneERK9CBoundBoxS2_RK7CVectori:near
extern aFFFFFFFFFFFFFF:byte
extern sscanf:near
public _ZN11CFileLoader13LoadStuntJumpEPKc
public loc_5b4732
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadStuntJumpEPKc:
sub esp, 094h
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 048h]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 06Ch]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 070h]
push edx
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 07Ch]
push eax
lea ecx, [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 0D0h]
lea edx, [esp + 060h]
push edx
lea eax, [esp + 05Ch]
push eax
push offset aFFFFFFFFFFFFFF
push ecx
call near ptr sscanf
add esp, 048h
cmp eax, 010h
jne near ptr loc_5b4732
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 058h], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [esp + 05Ch], eax
mov eax, dword ptr [esp + 024h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 060h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 064h], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 068h], eax
mov eax, dword ptr [esp + 4]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 070h], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 06Ch], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 074h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 078h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 028h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 080h], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 088h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 084h], ecx
mov ecx, dword ptr [esp + 014h]
push edx
mov dword ptr [esp + 090h], eax
lea eax, [esp + 05Ch]
mov dword ptr [esp + 094h], ecx
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 088h]
push edx
call near ptr _ZN17CStuntJumpManager6AddOneERK9CBoundBoxS2_RK7CVectori
add esp, 010h
loc_5b4732:
add esp, 094h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
