.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dd610:near
extern sub_7dd7b0:near
extern sub_7ddad0:near
extern sub_7ddd10:near
extern sub_7decc0:near
extern sub_7ded70:near
public sub_7d0720
public loc_7d0743
public loc_7d0773
public loc_7d078c
public loc_7d07a2
public loc_7d07ae
public loc_7d07c7
public loc_7d07de
public loc_7d07ea
public loc_7d0804
public loc_7d0816
public loc_7d0822
public loc_7d0837
public loc_7d08df
public loc_7d08ef
public loc_7d0919
public loc_7d091c
.text segment byte public use32 'CODE'
sub_7d0720:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov eax, dword ptr [esi + 0E4h]
test eax, eax
jne short loc_7d0743
mov al, byte ptr [esi + 0124h]
test al, al
jne short loc_7d0743
push esi
call near ptr sub_7dd610
add esp, 4
loc_7d0743:
mov al, byte ptr [esi + 0123h]
test al, al
db 0Fh,084h,0E6h,00h,00h,00h ; je 0x7d0837
test byte ptr [esi + 070h], 2
db 0Fh,084h,0DCh,00h,00h,00h ; je 0x7d0837
xor eax, eax
mov al, byte ptr [esi + 0124h]
cmp eax, 6
db 0Fh,087h,0CBh,00h,00h,00h ; ja 0x7d0837
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d091c]
dd offset loc_7d091c
loc_7d0773:
test byte ptr [esi + 0E4h], 7
je near ptr loc_7d0837
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d078c:
test byte ptr [esi + 0E4h], 7
jne short loc_7d07a2
cmp dword ptr [esi + 0C8h], 5
jae near ptr loc_7d0837
loc_7d07a2:
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d07ae:
mov eax, dword ptr [esi + 0E4h]
and eax, 7
cmp al, 4
je short loc_7d0837
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d07c7:
mov cl, byte ptr [esi + 0E4h]
mov eax, 3
db 084h,0C8h ; test al, cl
jne short loc_7d07de
cmp dword ptr [esi + 0C8h], eax
jae short loc_7d0837
loc_7d07de:
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d07ea:
mov ecx, dword ptr [esi + 0E4h]
and ecx, 3
cmp cl, 2
je short loc_7d0837
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d0804:
test byte ptr [esi + 0E4h], 1
jne short loc_7d0816
cmp dword ptr [esi + 0C8h], 2
jae short loc_7d0837
loc_7d0816:
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d0822:
test byte ptr [esi + 0E4h], 1
jne short loc_7d0837
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d0837:
mov dl, byte ptr [esi + 0126h]
mov al, byte ptr [esi + 0128h]
mov byte ptr [esi + 0108h], dl
mov dl, byte ptr [esi + 012Bh]
mov byte ptr [esi + 0109h], al
imul dl
mov ecx, dword ptr [esi + 0D4h]
mov byte ptr [esi + 010Bh], al
and eax, 0FFh
lea edi, [esi + 0100h]
imul eax, ecx
add eax, 7
mov dword ptr [edi], ecx
mov ecx, dword ptr [esi + 0ECh]
mov byte ptr [esi + 010Ah], dl
shr eax, 3
mov dword ptr [esi + 0104h], eax
push eax
mov eax, dword ptr [esp + 014h]
inc ecx
push eax
push ecx
push esi
call near ptr sub_7decc0
mov al, byte ptr [esi + 0123h]
add esp, 010h
test al, al
je short loc_7d08df
mov al, byte ptr [esi + 0124h]
cmp al, 6
jae short loc_7d08df
test byte ptr [esi + 070h], 2
je short loc_7d08df
mov edx, dword ptr [esi + 0ECh]
and eax, 0FFh
inc edx
push eax
push edx
push edi
call near ptr sub_7ddad0
mov eax, dword ptr [edi]
add esp, 0Ch
test eax, eax
jne short loc_7d08df
push esi
call near ptr sub_7dd7b0
add esp, 4
pop edi
pop esi
ret
loc_7d08df:
mov eax, dword ptr [esi + 070h]
test eax, eax
je short loc_7d08ef
push esi
call near ptr sub_7ded70
add esp, 4
loc_7d08ef:
push edi
push esi
call near ptr sub_7ddd10
mov eax, dword ptr [esi + 019Ch]
add esp, 8
test eax, eax
je short loc_7d0919
mov edx, dword ptr [esi + 0E4h]
xor ecx, ecx
mov cl, byte ptr [esi + 0124h]
push ecx
push edx
push esi
call eax
add esp, 0Ch
loc_7d0919:
pop edi
pop esi
ret
loc_7d091c:
dd offset loc_7d0773
dd offset loc_7d078c
dd offset loc_7d07ae
dd offset loc_7d07c7
dd offset loc_7d07ea
dd offset loc_7d0804
dd offset loc_7d0822
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
