.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones11AddCullZoneERK7CVectorffffffts:near
extern _ZN10CCullZones22AddMirrorAttributeZoneERK7CVectorfffffftffff:near
extern aFFFFFFFFFDD:byte
extern aFFFFFFFFFDFFFF:byte
extern sscanf:near
public _ZN11CFileLoader12LoadCullZoneEPKc
public loc_5b4bf2
.text segment byte public use32 'CODE'
_ZN11CFileLoader12LoadCullZoneEPKc:
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 068h]
push edx
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 068h]
push ecx
push offset aFFFFFFFFFDFFFF
push esi
mov dword ptr [esp + 060h], 0
call near ptr sscanf
add esp, 040h
cmp eax, 0Eh
jne short loc_5b4bf2
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 03Ch]
push ecx
push edx
push eax
lea ecx, [esp + 060h]
push ecx
call near ptr _ZN10CCullZones22AddMirrorAttributeZoneERK7CVectorfffffftffff
add esp, 030h
pop esi
add esp, 03Ch
ret
loc_5b4bf2:
lea edx, [esp + 020h]
push edx
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 018h]
push edx
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 05Ch]
push eax
push offset aFFFFFFFFFDD
push esi
call near ptr sscanf
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [esp + 04Ch]
push eax
mov eax, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [esp + 064h]
push eax
push ecx
push edx
lea eax, [esp + 088h]
push eax
call near ptr _ZN10CCullZones11AddCullZoneERK7CVectorffffffts
add esp, 058h
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
