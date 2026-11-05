.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones12ZonesVisitedE:byte
extern _ZN9CTheZones13ZonesRevealedE:byte
public _ZN9CTheZones18ResetZonesRevealedEv
.text segment byte public use32 'CODE'
_ZN9CTheZones18ResetZonesRevealedEv:
push edi
mov ecx, 019h
xor eax, eax
mov edi, offset _ZN9CTheZones12ZonesVisitedE
rep stosd
mov dword ptr ds:[_ZN9CTheZones13ZonesRevealedE], 0
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
