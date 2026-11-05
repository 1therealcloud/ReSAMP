.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__FindZoneForPoint:near
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern _ZN9CTheZones19NavigationZoneArrayE:byte
public _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone
public loc_57241d
public loc_57242a
public loc_572438
.text segment byte public use32 'CODE'
_ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone:
mov eax, dword ptr [esp + 4]
push 0
push eax
call near ptr CTheZones__FindZoneForPoint
add esp, 8
test eax, eax
je short loc_57242a
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_57241d
mov dword ptr [ecx], eax
loc_57241d:
movzx eax, word ptr [eax + 01Ch]
imul eax, eax, 011h
add eax, offset _ZN9CTheZones13ZoneInfoArrayE
ret
loc_57242a:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_572438
mov dword ptr [eax], offset _ZN9CTheZones19NavigationZoneArrayE
loc_572438:
mov eax, offset _ZN9CTheZones13ZoneInfoArrayE
ret
db 090h,090h
.text ends
end
