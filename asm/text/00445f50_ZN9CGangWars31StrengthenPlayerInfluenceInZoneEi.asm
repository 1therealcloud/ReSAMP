.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN9CGangWars20pZoneInfoToFightOverE:byte
public _ZN9CGangWars31StrengthenPlayerInfluenceInZoneEi
public loc_445f76
public loc_445f78
public loc_445f8d
public loc_445f96
public loc_445fc2
.text segment byte public use32 'CODE'
_ZN9CGangWars31StrengthenPlayerInfluenceInZoneEi:
mov ecx, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov dl, byte ptr [ecx + 1]
movzx eax, dl
test eax, eax
push ebx
je short loc_445f76
push esi
movzx esi, byte ptr [ecx + 2]
push edi
movzx edi, byte ptr [ecx]
add esi, edi
pop edi
cmp eax, esi
pop esi
jl short loc_445f76
mov bl, 1
jmp short loc_445f78
loc_445f76:
xor bl, bl
loc_445f78:
cmp dl, 037h
jae short loc_445f96
mov edx, dword ptr [esp + 8]
add eax, edx
cmp eax, 037h
jl short loc_445f8d
mov eax, 037h
loc_445f8d:
mov byte ptr [ecx + 1], al
mov ecx, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
loc_445f96:
test bl, bl
pop ebx
jne short loc_445fc2
movzx eax, byte ptr [ecx + 1]
test eax, eax
je short loc_445fc2
movzx edx, byte ptr [ecx + 2]
movzx ecx, byte ptr [ecx]
add edx, ecx
cmp eax, edx
jl short loc_445fc2
push 03F800000h
push 0EAh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_445fc2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
