.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__PointLiesWithinZone:near
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern unk_ba37a8:byte
extern unk_ba37aa:byte
extern unk_ba37ae:byte
extern unk_ba37b0:byte
extern unk_ba37ca:byte
public CTheZones__FindZoneForPoint
public loc_5723a4
public loc_5723b3
public loc_5723e5
public loc_5723f5
.text segment byte public use32 'CODE'
CTheZones__FindZoneForPoint:
push ecx
movsx eax, word ptr ds:[unk_ba37a8]
movsx ecx, word ptr ds:[unk_ba37aa]
movsx edx, word ptr ds:[unk_ba37b0]
push ebx
push ebp
movsx ebp, word ptr ds:[unk_ba37ae]
sub ebp, eax
mov eax, dword ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
sub ebp, ecx
add ebp, edx
db 066h,03Dh,01h,00h ; cmp ax, 1
mov ebx, offset _ZN9CTheZones19NavigationZoneArrayE
jbe short loc_5723f5
dec eax
movzx eax, ax
push esi
push edi
mov esi, offset unk_ba37ca
mov dword ptr [esp + 010h], eax
loc_5723a4:
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_5723b3
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_5723e5
loc_5723b3:
mov ecx, dword ptr [esp + 018h]
lea edi, [esi - 012h]
push edi
push ecx
call near ptr CTheZones__PointLiesWithinZone
add esp, 8
test al, al
je short loc_5723e5
movsx edx, word ptr [esi - 2]
movsx eax, word ptr [esi + 6]
movsx ecx, word ptr [esi + 4]
sub eax, edx
movsx edx, word ptr [esi]
add eax, ecx
sub eax, edx
cmp eax, ebp
jae short loc_5723e5
mov ebx, edi
mov ebp, eax
loc_5723e5:
mov eax, dword ptr [esp + 010h]
add esi, 020h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5723a4
pop edi
pop esi
loc_5723f5:
pop ebp
mov eax, ebx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
