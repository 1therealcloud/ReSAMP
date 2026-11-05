.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones19NavigationZoneArrayE:byte
public CTheZones__GetZone
.text segment byte public use32 'CODE'
CTheZones__GetZone:
movzx eax, word ptr [esp + 4]
shl eax, 5
add eax, offset _ZN9CTheZones19NavigationZoneArrayE
ret
db 090h,090h
.text ends
end
