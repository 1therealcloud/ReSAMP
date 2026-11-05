.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCanTWriteTrnsW:byte
extern aInvalidNumbe_0:byte
extern aTrns:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7da8c0:near
public sub_7dc4f0
public loc_7dc57e
public loc_7dc5a6
public loc_7dc5ba
public loc_7dc658
public loc_7dc73b
.text segment byte public use32 'CODE'
sub_7dc4f0:
mov eax, dword ptr [esp + 014h]
sub esp, 8
cmp eax, 3
push esi
push edi
jne near ptr loc_7dc5ba
mov edi, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 014h]
test edi, edi
jle near ptr loc_7dc5a6
xor eax, eax
mov ax, word ptr [esi + 0118h]
cmp edi, eax
jg near ptr loc_7dc5a6
push ebp
lea ecx, [esp + 018h]
push edi
push ecx
call near ptr sub_7da8c0
lea edx, [esp + 020h]
push 4
push edx
push esi
call near ptr sub_7d2be0
push 4
push offset aTrns
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aTrns
push esi
call near ptr sub_7d2e30
mov ebp, dword ptr [esp + 04Ch]
add esp, 030h
test ebp, ebp
je short loc_7dc57e
test edi, edi
jbe short loc_7dc57e
push edi
push ebp
push esi
call near ptr sub_7d2e30
push edi
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dc57e:
mov eax, dword ptr [esi + 0110h]
lea ecx, [esp + 018h]
push eax
push ecx
call near ptr sub_7da8c0
lea edx, [esp + 020h]
push 4
push edx
push esi
call near ptr sub_7d2be0
add esp, 014h
pop ebp
pop edi
pop esi
add esp, 8
ret
loc_7dc5a6:
push offset aInvalidNumbe_0
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
add esp, 8
ret
loc_7dc5ba:
test eax, eax
jne near ptr loc_7dc658
mov ecx, dword ptr [esp + 01Ch]
push 2
mov ax, word ptr [ecx + 8]
mov edx, eax
mov byte ptr [esp + 0Dh], al
lea eax, [esp + 020h]
shr edx, 8
push eax
mov byte ptr [esp + 010h], dl
call near ptr sub_7da8c0
mov esi, dword ptr [esp + 01Ch]
lea ecx, [esp + 024h]
push 4
push ecx
push esi
call near ptr sub_7d2be0
push 4
push offset aTrns
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aTrns
push esi
call near ptr sub_7d2e30
lea edx, [esp + 038h]
push 2
push edx
push esi
call near ptr sub_7d2e30
lea eax, [esp + 044h]
push 2
push eax
push esi
call near ptr sub_7d2be0
mov ecx, dword ptr [esi + 0110h]
add esp, 048h
lea edx, [esp + 014h]
push ecx
push edx
call near ptr sub_7da8c0
lea eax, [esp + 01Ch]
push 4
push eax
push esi
call near ptr sub_7d2be0
add esp, 014h
pop edi
pop esi
add esp, 8
ret
loc_7dc658:
cmp eax, 2
jne near ptr loc_7dc73b
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
mov esi, dword ptr [esp + 014h]
push 4
mov ax, word ptr [ecx + 2]
mov byte ptr [esp + 020h], 0
mov edx, eax
mov byte ptr [esp + 0Dh], al
xor eax, eax
mov byte ptr [esp + 021h], 0
mov ax, word ptr [ecx + 4]
mov byte ptr [esp + 022h], 0
shr edx, 8
mov byte ptr [esp + 0Ch], dl
mov edx, eax
mov byte ptr [esp + 0Fh], al
xor eax, eax
mov ax, word ptr [ecx + 6]
mov byte ptr [esp + 023h], 6
shr edx, 8
mov byte ptr [esp + 0Eh], dl
mov ecx, eax
lea edx, [esp + 020h]
mov byte ptr [esp + 011h], al
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 018h], cl
call near ptr sub_7d2be0
push 4
push offset aTrns
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aTrns
push esi
call near ptr sub_7d2e30
lea eax, [esp + 030h]
push 6
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 03Ch]
push 6
push ecx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 014h], dl
mov edx, eax
mov byte ptr [esp + 017h], al
lea eax, [esp + 014h]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 021h], cl
mov byte ptr [esp + 022h], dl
call near ptr sub_7d2be0
add esp, 0Ch
pop edi
pop esi
add esp, 8
ret
loc_7dc73b:
mov ecx, dword ptr [esp + 014h]
push offset aCanTWriteTrnsW
push ecx
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
