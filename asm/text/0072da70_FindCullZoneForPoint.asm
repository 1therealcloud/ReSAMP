.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCullZoneBase__containsPoint:near
extern _cullZoneCount:byte
extern _cullZones:byte
public FindCullZoneForPoint
public loc_72da90
public loc_72dab8
public loc_72dabf
.text segment byte public use32 'CODE'
FindCullZoneForPoint:
push ebx
mov ebx, dword ptr ds:[_cullZoneCount]
push ebp
push esi
push edi
xor edi, edi
test ebx, ebx
jle short loc_72dab8
mov ebp, dword ptr [esp + 01Ch]
mov esi, offset _cullZones
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72da90:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov ecx, esi
mov dword ptr [eax + 8], ebp
call near ptr CCullZoneBase__containsPoint
test al, al
jne short loc_72dabf
inc edi
add esi, 018h
cmp edi, ebx
jl short loc_72da90
loc_72dab8:
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_72dabf:
lea eax, [edi + edi*2]
pop edi
pop esi
pop ebp
lea eax, [eax*8 + _cullZones]
pop ebx
ret
db 090h,090h
.text ends
end
