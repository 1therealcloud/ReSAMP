.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN9CGangWars20pZoneInfoToFightOverE:byte
public _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii
public loc_445ff0
public loc_445ff2
public loc_446038
public loc_44604d
.text segment byte public use32 'CODE'
_ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii:
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
movzx ecx, byte ptr [eax + 1]
test ecx, ecx
push esi
push edi
je short loc_445ff0
movzx edx, byte ptr [eax + 2]
movzx esi, byte ptr [eax]
add edx, esi
cmp ecx, edx
jl short loc_445ff0
mov dl, 1
jmp short loc_445ff2
loc_445ff0:
xor dl, dl
loc_445ff2:
movzx esi, byte ptr [eax + 2]
movzx edi, byte ptr [eax]
add ecx, esi
add edi, ecx
pop edi
pop esi
je short loc_44604d
mov ecx, dword ptr [esp + 4]
push ebx
mov bl, byte ptr [esp + 0Ch]
add byte ptr [eax + ecx*1], bl
test dl, dl
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov cl, byte ptr [eax + 1]
mov byte ptr [eax + 1], cl
pop ebx
je short loc_44604d
mov ecx, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
movzx eax, byte ptr [ecx + 1]
test eax, eax
je short loc_446038
movzx edx, byte ptr [ecx + 2]
movzx ecx, byte ptr [ecx]
add edx, ecx
cmp eax, edx
jge short loc_44604d
loc_446038:
mov dword ptr [esp + 8], 03F800000h
mov dword ptr [esp + 4], 0EBh
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_44604d:
ret
db 090h,090h
.text ends
end
