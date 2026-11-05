.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAudioZones16RegisterAudioBoxEPcibffffff:near
extern _ZN11CAudioZones19RegisterAudioSphereEPcibffff:near
extern aSDDFFFF:byte
extern aSDDFFFFFF:byte
extern sscanf:near
public _ZN11CFileLoader13LoadAudioZoneEPKc
public loc_5b4df7
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadAudioZoneEPKc:
sub esp, 034h
push esi
mov esi, dword ptr [esp + 03Ch]
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 048h]
push edx
push offset aSDDFFFFFF
push esi
call near ptr sscanf
add esp, 02Ch
cmp eax, 9
jne short loc_5b4df7
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 8]
push ecx
mov ecx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 020h]
test eax, eax
push ecx
mov ecx, dword ptr [esp + 028h]
setne al
push edx
lea edx, [esp + 040h]
push eax
push ecx
push edx
call near ptr _ZN11CAudioZones16RegisterAudioBoxEPcibffffff
add esp, 024h
pop esi
add esp, 034h
ret
loc_5b4df7:
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 010h]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 040h]
push eax
push offset aSDDFFFF
push esi
call near ptr sscanf
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
mov eax, dword ptr [esp + 044h]
push ecx
mov ecx, dword ptr [esp + 044h]
test ecx, ecx
setne dl
lea ecx, [esp + 05Ch]
push edx
push eax
push ecx
call near ptr _ZN11CAudioZones19RegisterAudioSphereEPcibffff
add esp, 040h
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
