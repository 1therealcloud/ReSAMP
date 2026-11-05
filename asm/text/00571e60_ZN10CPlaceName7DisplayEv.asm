.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud11SetZoneNameEPth:near
extern _ZN5CZone17GetTranslatedNameEv:near
public _ZN10CPlaceName7DisplayEv
public loc_571e78
.text segment byte public use32 'CODE'
_ZN10CPlaceName7DisplayEv:
push ecx
mov ecx, dword ptr [ecx]
test ecx, ecx
je short loc_571e78
call near ptr _ZN5CZone17GetTranslatedNameEv
push 0
push eax
call near ptr _ZN4CHud11SetZoneNameEPth
add esp, 0Ch
ret
loc_571e78:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
push 0
push eax
call near ptr _ZN4CHud11SetZoneNameEPth
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
