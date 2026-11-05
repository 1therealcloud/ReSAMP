.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TrafficLightCheat:near
extern _?TimeToSwitchTrafficLightToRed:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern fZero:byte
extern sub_420920:near
extern sub_420950:near
extern unk_858b44:byte
extern unk_858c48:byte
extern unk_858c58:byte
extern unk_858ccc:byte
extern unk_858fd4:byte
extern unk_85a5c0:byte
extern unk_96f854:byte
extern unk_96f974:byte
public sub_49d610
public loc_49d6aa
public loc_49d6c5
public loc_49d6dd
public loc_49d6f9
public loc_49d70d
public loc_49d78b
public loc_49d793
public loc_49d7ae
public loc_49d7b0
public loc_49d820
public loc_49d83b
public loc_49d853
public loc_49d86f
public loc_49d883
public loc_49d901
public loc_49d909
public loc_49d924
public loc_49d926
public loc_49d9a3
public loc_49d9be
public loc_49d9d6
public loc_49d9f0
public loc_49da04
public loc_49da82
public loc_49da8a
public loc_49daa5
public loc_49daa7
.text segment byte public use32 'CODE'
sub_49d610:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je near ptr loc_49daa7
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
je near ptr loc_49daa7
mov ax, word ptr [esi + 03A4h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_49d7b0
movzx ecx, ax
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_49d7b0
movzx eax, ax
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
add eax, dword ptr [edx*4 + unk_96f974]
mov edi, eax
mov al, byte ptr [edi + 0Ch]
and al, 3
mov byte ptr [esp + 0Fh], al
je near ptr loc_49d7b0
mov bl, byte ptr [edi + 0Bh]
shr bl, 6
and bl, 1
je short loc_49d6aa
lea eax, [esi + 0390h]
push eax
lea ecx, [edi + 4]
call near ptr sub_420920
test al, al
je near ptr loc_49d7b0
loc_49d6aa:
test bl, bl
jne short loc_49d6c5
lea ecx, [esi + 0390h]
push ecx
lea ecx, [edi + 4]
call near ptr sub_420950
test al, al
je near ptr loc_49d7b0
loc_49d6c5:
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_49d6f9
cmp byte ptr [esp + 0Fh], 1
jne short loc_49d6dd
call near ptr TrafficLightCheat
test al, al
jne short loc_49d6f9
loc_49d6dd:
mov dl, byte ptr [edi + 0Ch]
and dl, 3
cmp dl, 2
jne near ptr loc_49daa7
call near ptr _?TimeToSwitchTrafficLightToRed
test al, al
je near ptr loc_49daa7
loc_49d6f9:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_49d78b
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_49d70d:
movsx edx, word ptr [edi + 2]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [edi]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [eax + 4]
movsx eax, byte ptr [edi + 9]
mov dword ptr [esp + 010h], eax
movsx eax, byte ptr [edi + 8]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
cmp byte ptr [esi + 03B5h], 0FFh
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [ecx]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
jne short loc_49d793
test ah, 041h
jne short loc_49d7ae
fcomp dword ptr ds:[unk_858ccc]
fnstsw ax
test ah, 5
jp short loc_49d7b0
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49d78b:
add eax, 030h
jmp near ptr loc_49d70d
loc_49d793:
test ah, 5
jp short loc_49d7ae
fcomp dword ptr ds:[unk_858fd4]
fnstsw ax
test ah, 041h
jne short loc_49d7b0
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49d7ae:
fstp st(0)
loc_49d7b0:
mov ax, word ptr [esi + 03A6h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_49d926
movzx ecx, ax
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_49d926
movzx eax, ax
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
add eax, dword ptr [edx*4 + unk_96f974]
mov edi, eax
mov al, byte ptr [edi + 0Ch]
and al, 3
mov byte ptr [esp + 0Fh], al
je near ptr loc_49d926
mov bl, byte ptr [edi + 0Bh]
shr bl, 6
and bl, 1
je short loc_49d820
lea eax, [esi + 0394h]
push eax
lea ecx, [edi + 4]
call near ptr sub_420920
test al, al
je near ptr loc_49d926
loc_49d820:
test bl, bl
jne short loc_49d83b
lea ecx, [esi + 0394h]
push ecx
lea ecx, [edi + 4]
call near ptr sub_420950
test al, al
je near ptr loc_49d926
loc_49d83b:
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_49d86f
cmp byte ptr [esp + 0Fh], 1
jne short loc_49d853
call near ptr TrafficLightCheat
test al, al
jne short loc_49d86f
loc_49d853:
mov dl, byte ptr [edi + 0Ch]
and dl, 3
cmp dl, 2
jne near ptr loc_49daa7
call near ptr _?TimeToSwitchTrafficLightToRed
test al, al
je near ptr loc_49daa7
loc_49d86f:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_49d901
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_49d883:
movsx edx, word ptr [edi + 2]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [edi]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [eax + 4]
movsx eax, byte ptr [edi + 9]
mov dword ptr [esp + 010h], eax
movsx eax, byte ptr [edi + 8]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
cmp byte ptr [esi + 03B6h], 0FFh
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [ecx]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
jne short loc_49d909
test ah, 041h
jne short loc_49d924
fcomp dword ptr ds:[unk_858ccc]
fnstsw ax
test ah, 5
jp short loc_49d926
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49d901:
add eax, 030h
jmp near ptr loc_49d883
loc_49d909:
test ah, 5
jp short loc_49d924
fcomp dword ptr ds:[unk_858fd4]
fnstsw ax
test ah, 041h
jne short loc_49d926
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49d924:
fstp st(0)
loc_49d926:
mov ax, word ptr [esi + 03A8h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_49daa7
movzx ecx, ax
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_49daa7
movzx eax, ax
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
add eax, dword ptr [edx*4 + unk_96f974]
mov edi, eax
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 018h
jne near ptr loc_49daa7
mov al, byte ptr [edi + 0Ch]
and al, 3
mov byte ptr [esp + 0Fh], al
je near ptr loc_49daa7
mov bl, byte ptr [edi + 0Bh]
shr bl, 6
and bl, 1
je short loc_49d9a3
lea ecx, [esi + 0398h]
push ecx
lea ecx, [edi + 4]
call near ptr sub_420920
test al, al
je near ptr loc_49daa7
loc_49d9a3:
test bl, bl
jne short loc_49d9be
lea edx, [esi + 0398h]
push edx
lea ecx, [edi + 4]
call near ptr sub_420950
test al, al
je near ptr loc_49daa7
loc_49d9be:
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_49d9f0
cmp byte ptr [esp + 0Fh], 1
jne short loc_49d9d6
call near ptr TrafficLightCheat
test al, al
jne short loc_49d9f0
loc_49d9d6:
mov al, byte ptr [edi + 0Ch]
and al, 3
cmp al, 2
jne near ptr loc_49daa7
call near ptr _?TimeToSwitchTrafficLightToRed
test al, al
je near ptr loc_49daa7
loc_49d9f0:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_49da82
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_49da04:
movsx edx, word ptr [edi + 2]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [edi]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [eax + 4]
movsx eax, byte ptr [edi + 9]
mov dword ptr [esp + 010h], eax
movsx eax, byte ptr [edi + 8]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
cmp byte ptr [esi + 03B4h], 0FFh
fmul dword ptr ds:[unk_858c48]
fsubr dword ptr [ecx]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
jne short loc_49da8a
test ah, 041h
jne short loc_49daa5
fcomp dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 5
jp short loc_49daa7
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49da82:
add eax, 030h
jmp near ptr loc_49da04
loc_49da8a:
test ah, 5
jp short loc_49daa5
fcomp dword ptr ds:[unk_85a5c0]
fnstsw ax
test ah, 041h
jne short loc_49daa7
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_49daa5:
fstp st(0)
loc_49daa7:
pop edi
pop esi
xor al, al
pop ebx
add esp, 8
ret
.text ends
end
