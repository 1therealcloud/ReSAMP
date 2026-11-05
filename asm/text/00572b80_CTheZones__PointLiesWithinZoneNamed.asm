.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__PointLiesWithinZone:near
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
public CTheZones__PointLiesWithinZoneNamed
public loc_572bb0
public loc_572bda
public loc_572be7
public loc_572bee
public loc_572c04
public loc_572c2f
public loc_572c35
.text segment byte public use32 'CODE'
CTheZones__PointLiesWithinZoneNamed:
mov eax, dword ptr [esp + 010h]
sub eax, 0
push ebx
push ebp
push esi
push edi
je short loc_572bee
sub eax, 2
jne near ptr loc_572c35
mov bx, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
xor esi, esi
test bx, bx
jbe near ptr loc_572c35
mov ebp, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
loc_572bb0:
movzx eax, si
shl eax, 5
add eax, offset _ZN9CTheZones19NavigationZoneArrayE
mov ecx, dword ptr [eax]
cmp ecx, edi
jne short loc_572bda
mov edx, dword ptr [eax + 4]
cmp edx, ebp
jne short loc_572bda
push eax
mov eax, dword ptr [esp + 018h]
push eax
call near ptr CTheZones__PointLiesWithinZone
add esp, 8
test al, al
jne short loc_572be7
loc_572bda:
inc esi
cmp si, bx
jb short loc_572bb0
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_572be7:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_572bee:
mov bx, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
xor esi, esi
test bx, bx
jbe short loc_572c35
mov ebp, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
loc_572c04:
movzx eax, si
shl eax, 5
add eax, offset _ZN9CTheZones19NavigationZoneArrayE
mov ecx, dword ptr [eax + 8]
cmp ecx, edi
jne short loc_572c2f
mov edx, dword ptr [eax + 0Ch]
cmp edx, ebp
jne short loc_572c2f
push eax
mov eax, dword ptr [esp + 018h]
push eax
call near ptr CTheZones__PointLiesWithinZone
add esp, 8
test al, al
jne short loc_572be7
loc_572c2f:
inc esi
cmp si, bx
jb short loc_572c04
loc_572c35:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
