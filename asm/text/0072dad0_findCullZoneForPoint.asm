.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCullZoneBase__containsPoint:near
extern _Z15FindPlayerCoorsi:near
extern _cullZoneCount2:byte
extern _cullZones2:byte
public _findCullZoneForPoint
public loc_72db00
public loc_72db22
public loc_72db2f
public loc_72db39
.text segment byte public use32 'CODE'
_findCullZoneForPoint:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
lea eax, [esp + 010h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov eax, dword ptr ds:[_cullZoneCount2]
add esp, 8
xor edi, edi
test eax, eax
jle short loc_72db2f
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 014h]
mov esi, offset _cullZones2
mov edi, edi
loc_72db00:
test byte ptr [esi + 010h], 2
je short loc_72db22
mov edx, dword ptr [esp + 010h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx + 8], ebp
mov ecx, esi
call near ptr CCullZoneBase__containsPoint
test al, al
jne short loc_72db39
loc_72db22:
mov eax, dword ptr ds:[_cullZoneCount2]
inc edi
add esi, 012h
cmp edi, eax
jl short loc_72db00
loc_72db2f:
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_72db39:
lea eax, [edi + edi*8]
pop edi
pop esi
pop ebp
lea eax, [eax*2 + _cullZones2]
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
