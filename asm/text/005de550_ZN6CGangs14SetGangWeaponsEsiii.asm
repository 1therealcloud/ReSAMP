.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGangs4GangE:byte
public _ZN6CGangs14SetGangWeaponsEsiii
public loc_5de568
public loc_5de573
public loc_5de57e
.text segment byte public use32 'CODE'
_ZN6CGangs14SetGangWeaponsEsiii:
movsx eax, word ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
shl eax, 4
add eax, offset _ZN6CGangs4GangE
test ecx, ecx
jl short loc_5de568
mov dword ptr [eax + 4], ecx
loc_5de568:
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
jl short loc_5de573
mov dword ptr [eax + 8], ecx
loc_5de573:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
jl short loc_5de57e
mov dword ptr [eax + 0Ch], ecx
loc_5de57e:
ret
db 090h
.text ends
end
