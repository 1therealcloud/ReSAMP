.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _ZN9CTheZones12MapZoneArrayE:byte
extern _ZN9CTheZones12ZonesVisitedE:byte
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern _ZN9CTheZones13ZonesRevealedE:byte
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones21TotalNumberOfMapZonesE:byte
extern _ZN9CTheZones22TotalNumberOfZoneInfosE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
public _ZN9CTheZones4SaveEv
public loc_5d2ea0
public loc_5d2ec0
public loc_5d2ed0
public loc_5d2ef1
public loc_5d2f00
public loc_5d2f21
.text segment byte public use32 'CODE'
_ZN9CTheZones4SaveEv:
push esi
push 4
push offset _ZN9CTheZones11m_CurrLevelE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
push offset _ZN9CTheZones28TotalNumberOfNavigationZonesE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
push offset _ZN9CTheZones22TotalNumberOfZoneInfosE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
push offset _ZN9CTheZones21TotalNumberOfMapZonesE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
xor esi, esi
add esp, 020h
cmp word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], si
jbe short loc_5d2ec0
nop
loc_5d2ea0:
movzx eax, si
shl eax, 5
add eax, offset _ZN9CTheZones19NavigationZoneArrayE
push 020h
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
inc esi
cmp si, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
jb short loc_5d2ea0
loc_5d2ec0:
xor esi, esi
cmp word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE], si
jbe short loc_5d2ef1
jmp short loc_5d2ed0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d2ed0:
movzx ecx, si
imul ecx, ecx, 011h
add ecx, offset _ZN9CTheZones13ZoneInfoArrayE
push 011h
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
inc esi
cmp si, word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE]
jb short loc_5d2ed0
loc_5d2ef1:
xor esi, esi
cmp word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE], si
jbe short loc_5d2f21
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d2f00:
movzx edx, si
shl edx, 5
add edx, offset _ZN9CTheZones12MapZoneArrayE
push 020h
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
inc esi
cmp si, word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE]
jb short loc_5d2f00
loc_5d2f21:
push 064h
push offset _ZN9CTheZones12ZonesVisitedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN9CTheZones13ZonesRevealedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
mov al, 1
pop esi
ret
.text ends
end
