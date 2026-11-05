.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones10CreateZoneEPc9eZoneTypeffffff10eLevelNameS0_:near
extern aSDFFFFFFDS:byte
extern sscanf:near
public _ZN11CFileLoader8LoadZoneEPKc
public loc_5b4b36
.text segment byte public use32 'CODE'
_ZN11CFileLoader8LoadZoneEPKc:
sub esp, 044h
lea eax, [esp + 8]
push eax
lea ecx, [esp + 4]
push ecx
lea edx, [esp + 024h]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 068h]
lea edx, [esp + 024h]
push edx
lea eax, [esp + 050h]
push eax
push offset aSDFFFFFFDS
push ecx
call near ptr sscanf
add esp, 030h
cmp eax, 0Ah
jne short loc_5b4b36
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [esp + 01Ch]
lea edx, [esp + 8]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push eax
push ecx
lea edx, [esp + 050h]
push edx
call near ptr _ZN9CTheZones10CreateZoneEPc9eZoneTypeffffff10eLevelNameS0_
add esp, 028h
loc_5b4b36:
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
