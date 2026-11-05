.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fRadarLoadedTilesLowrX:byte
extern fRadarLoadedTilesLowrY:byte
extern fRadarLoadedTilesUprX:byte
extern fRadarLoadedTilesUprY:byte
public _ZN6CRadar14SetupRadarRectEii
.text segment byte public use32 'CODE'
_ZN6CRadar14SetupRadarRectEii:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
add ecx, -6
mov eax, 5
sub eax, edx
mov edx, ecx
imul edx, edx, 01F4h
add ecx, 2
imul ecx, ecx, 01F4h
sub edx, 01F4h
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
mov ecx, eax
imul ecx, ecx, 01F4h
fstp dword ptr ds:[fRadarLoadedTilesUprX]
fild dword ptr [esp + 4]
fstp dword ptr ds:[fRadarLoadedTilesLowrX]
add eax, 2
imul eax, eax, 01F4h
sub ecx, 01F4h
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fstp dword ptr ds:[fRadarLoadedTilesLowrY]
fild dword ptr [esp + 4]
fstp dword ptr ds:[fRadarLoadedTilesUprY]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
