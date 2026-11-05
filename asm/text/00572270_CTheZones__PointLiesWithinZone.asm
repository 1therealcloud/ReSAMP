.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTheZones__PointLiesWithinZone
public loc_5722fd
.text segment byte public use32 'CODE'
CTheZones__PointLiesWithinZone:
mov ecx, dword ptr [esp + 8]
movsx eax, word ptr [ecx + 010h]
mov edx, dword ptr [esp + 4]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
jp short loc_5722fd
movsx eax, word ptr [ecx + 016h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 1
jne short loc_5722fd
movsx eax, word ptr [ecx + 012h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jp short loc_5722fd
movsx eax, word ptr [ecx + 018h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 1
jne short loc_5722fd
movsx eax, word ptr [ecx + 014h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 041h
jp short loc_5722fd
movsx ecx, word ptr [ecx + 01Ah]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 1
jne short loc_5722fd
mov al, 1
ret
loc_5722fd:
xor al, al
ret
.text ends
end
