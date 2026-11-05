.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _ZN9CTheZones12MapZoneArrayE:byte
extern _ZN9CTheZones12ZonesVisitedE:byte
extern _ZN9CTheZones13ZonesRevealedE:byte
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones21TotalNumberOfMapZonesE:byte
extern _ZN9CTheZones22TotalNumberOfZoneInfosE:byte
extern _ZN9CTheZones27InitZonesPopulationSettingsEv:near
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern aThemap:byte
extern globalZoneName:byte
extern unk_865068:byte
extern unk_86506a:byte
extern unk_865070:byte
extern unk_ba190c:byte
extern unk_ba190e:byte
extern unk_ba1910:byte
extern unk_ba1914:byte
extern unk_ba1916:byte
extern unk_ba1918:byte
extern unk_ba191a:byte
extern unk_ba191c:byte
extern unk_ba191e:byte
extern unk_ba1920:byte
extern unk_ba1922:byte
extern unk_ba1927:byte
extern unk_ba379c:byte
extern unk_ba37a0:byte
extern unk_ba37a4:byte
extern unk_ba37a8:byte
extern unk_ba37aa:byte
extern unk_ba37ac:byte
extern unk_ba37ae:byte
extern unk_ba37b0:byte
extern unk_ba37b2:byte
extern unk_ba37b6:byte
extern unk_ba37b7:byte
public _ZN9CTheZones4InitEv
public loc_572680
public loc_572753
.text segment byte public use32 'CODE'
_ZN9CTheZones4InitEv:
push ebx
push ebp
push esi
push edi
mov eax, offset unk_ba37a0
mov ecx, 017Ch
xor ebx, ebx
loc_572680:
mov dword ptr [eax - 8], ebx
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebx
mov word ptr [eax + 8], bx
mov word ptr [eax + 0Ah], bx
mov word ptr [eax + 0Ch], bx
mov word ptr [eax + 0Eh], bx
mov word ptr [eax + 010h], bx
mov word ptr [eax + 012h], bx
mov byte ptr [eax + 016h], bl
mov word ptr [eax + 014h], bx
add eax, 020h
dec ecx
jne short loc_572680
call near ptr _ZN9CTheZones27InitZonesPopulationSettingsEv
xor eax, eax
mov ecx, 019h
mov edi, offset _ZN9CTheZones12ZonesVisitedE
rep stosd
mov eax, dword ptr ds:[globalZoneName]
mov ecx, dword ptr ds:[unk_865070]
mov esi, 1
mov ebp, 0FFFFF448h
mov edi, 0BB8h
mov dword ptr ds:[_ZN9CTheZones19NavigationZoneArrayE], eax
mov dword ptr ds:[unk_ba379c], ecx
mov dword ptr ds:[unk_ba37a0], eax
mov dword ptr ds:[unk_ba37a4], ecx
mov word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], si
mov word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE], si
mov dword ptr ds:[_ZN9CTheZones13ZonesRevealedE], ebx
mov word ptr ds:[unk_ba37a8], bp
mov word ptr ds:[unk_ba37aa], bp
mov word ptr ds:[unk_ba37ac], 0F830h
mov word ptr ds:[unk_ba37ae], di
mov word ptr ds:[unk_ba37b0], di
mov word ptr ds:[unk_ba37b2], 07D0h
mov byte ptr ds:[unk_ba37b7], bl
mov byte ptr ds:[unk_ba37b6], bl
mov dword ptr ds:[_ZN9CTheZones11m_CurrLevelE], ebx
mov eax, offset unk_ba1910
mov ecx, 027h
mov dl, 3
loc_572753:
mov dword ptr [eax - 8], ebx
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebx
mov word ptr [eax + 8], bx
mov word ptr [eax + 0Ah], bx
mov word ptr [eax + 0Ch], bx
mov word ptr [eax + 0Eh], bx
mov word ptr [eax + 010h], bx
mov word ptr [eax + 012h], bx
mov byte ptr [eax + 016h], dl
mov word ptr [eax + 014h], bx
add eax, 020h
dec ecx
jne short loc_572753
mov eax, dword ptr ds:[aThemap]
mov cl, byte ptr ds:[unk_86506a]
mov word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE], si
mov si, word ptr ds:[unk_865068]
mov word ptr ds:[unk_ba191e], di
mov word ptr ds:[unk_ba1920], di
pop edi
mov word ptr ds:[unk_ba190c], si
mov word ptr ds:[unk_ba1914], si
pop esi
mov word ptr ds:[unk_ba1918], bp
mov word ptr ds:[unk_ba191a], bp
pop ebp
mov byte ptr ds:[unk_ba1927], bl
mov dword ptr ds:[_ZN9CTheZones12MapZoneArrayE], eax
mov byte ptr ds:[unk_ba190e], cl
mov dword ptr ds:[unk_ba1910], eax
mov byte ptr ds:[unk_ba1916], cl
mov word ptr ds:[unk_ba191c], 0F830h
mov word ptr ds:[unk_ba1922], 07D0h
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
