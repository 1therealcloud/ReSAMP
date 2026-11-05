.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__PointLiesWithinZone:near
extern _ZN9CTheZones12MapZoneArrayE:byte
extern _ZN9CTheZones21TotalNumberOfMapZonesE:byte
public _ZN9CTheZones20GetLevelFromPositionEPK7CVector
public loc_572320
public loc_57233f
public loc_572348
.text segment byte public use32 'CODE'
_ZN9CTheZones20GetLevelFromPositionEPK7CVector:
push ebx
push ebp
push esi
push edi
mov di, word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE]
mov esi, 1
cmp di, si
mov ebp, offset _ZN9CTheZones12MapZoneArrayE
jbe short loc_57233f
mov ebx, dword ptr [esp + 014h]
mov edi, edi
loc_572320:
movzx eax, si
shl eax, 5
add eax, offset _ZN9CTheZones12MapZoneArrayE
push eax
push ebx
call near ptr CTheZones__PointLiesWithinZone
add esp, 8
test al, al
jne short loc_572348
inc esi
cmp si, di
jb short loc_572320
loc_57233f:
movzx eax, byte ptr [ebp + 01Fh]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_572348:
movzx eax, si
pop edi
shl eax, 5
pop esi
add eax, offset _ZN9CTheZones12MapZoneArrayE
movzx eax, byte ptr [eax + 01Fh]
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
