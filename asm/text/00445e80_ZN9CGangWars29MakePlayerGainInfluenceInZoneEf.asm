.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN9CGangWars20pZoneInfoToFightOverE:byte
extern __ftol2:near
extern fOne:byte
public _ZN9CGangWars29MakePlayerGainInfluenceInZoneEf
public loc_445ea7
public loc_445eac
public loc_445eb0
public loc_445ee7
public loc_445f00
public loc_445f37
.text segment byte public use32 'CODE'
_ZN9CGangWars29MakePlayerGainInfluenceInZoneEf:
sub esp, 8
push ebp
push edi
mov edi, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
movzx eax, byte ptr [edi + 1]
xor ebp, ebp
test eax, eax
je short loc_445ea7
movzx ecx, byte ptr [edi + 2]
movzx edx, byte ptr [edi]
add ecx, edx
cmp eax, ecx
mov byte ptr [esp + 0Bh], 1
jge short loc_445eac
loc_445ea7:
mov byte ptr [esp + 0Bh], 0
loc_445eac:
push ebx
push esi
xor esi, esi
loc_445eb0:
cmp esi, 1
je short loc_445f00
movzx ebx, byte ptr [edi + esi*1]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], ebx
fimul dword ptr [esp + 014h]
call near ptr __ftol2
mov byte ptr [edi + esi*1], al
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
cmp byte ptr [eax + esi*1], 4
jae short loc_445ee7
mov byte ptr [eax + esi*1], 0
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
loc_445ee7:
mov cl, byte ptr [eax + esi*1]
mov dl, byte ptr [eax + 1]
sub bl, cl
add dl, bl
mov byte ptr [eax + 1], dl
mov edi, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
movzx eax, byte ptr [edi + esi*1]
add ebp, eax
loc_445f00:
inc esi
cmp esi, 0Ah
jl short loc_445eb0
mov al, byte ptr [esp + 013h]
test al, al
pop esi
pop ebx
jne short loc_445f37
movzx eax, byte ptr [edi + 1]
test eax, eax
je short loc_445f37
movzx ecx, byte ptr [edi + 2]
movzx edx, byte ptr [edi]
add ecx, edx
cmp eax, ecx
jl short loc_445f37
push 03F800000h
push 0EAh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_445f37:
xor eax, eax
test ebp, ebp
pop edi
sete al
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
