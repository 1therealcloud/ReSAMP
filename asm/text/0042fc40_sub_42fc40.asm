.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern sub_41b950:near
extern sub_420920:near
extern sub_42b470:near
extern sub_42bd20:near
extern unk_85900c:byte
public sub_42fc40
public loc_42fc9d
public loc_42fcff
public loc_42fd2c
public loc_42fd56
public loc_42fd7a
public loc_42fdd7
public loc_42fdf4
public loc_42fe08
public loc_42fe27
public loc_42fe39
public loc_42fe41
public loc_42fe4d
public loc_42fe50
public loc_42ff08
public loc_42ff0b
public loc_42ff88
public loc_42ff8f
public loc_42ff98
public loc_42ffa0
public loc_42ffdc
public loc_42ffec
.text segment byte public use32 'CODE'
sub_42fc40:
mov eax, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
sub esp, 024h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 034h]
movzx ecx, word ptr [esi + 020h]
lea edx, [ecx + eax*1]
mov eax, 010624DD3h
mul edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
push edi
mov edi, edx
mov eax, 010624DD3h
mul ecx
shr edi, 7
shr edx, 7
cmp edx, edi
db 0Fh,084h,013h,03h,00h,00h ; je 0x42ff8f
movsx eax, byte ptr [esi + 03BAh]
add eax, -2
cmp eax, 03Bh
db 0Fh,087h,0F9h,02h,00h,00h ; ja 0x42ff88
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x42ffa0]
dd offset loc_42ffa0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x42ff98]
dd offset loc_42ff98
loc_42fc9d:
lea edx, [esp + 010h]
push edx
lea eax, [esp + 018h]
push eax
mov edi, 0FFFFh
push esi
mov word ptr [esp + 020h], di
mov word ptr [esp + 01Ch], di
call near ptr sub_42bd20
mov ax, word ptr [esp + 020h]
add esp, 0Ch
cmp ax, di
db 0Fh,084h,0C2h,02h,00h,00h ; je 0x42ff8f
cmp word ptr [esi + 0390h], ax
lea edi, [esi + 0390h]
jne short loc_42fcff
mov cx, word ptr [edi + 2]
cmp cx, word ptr [esp + 016h]
jne short loc_42fcff
lea edx, [esp + 010h]
push edx
lea ecx, [esi + 0394h]
call near ptr sub_420920
test al, al
db 0Fh,085h,089h,02h,00h,00h ; jne 0x42ff88
loc_42fcff:
mov ax, word ptr [edi]
cmp ax, word ptr [esp + 010h]
jne short loc_42fd2c
mov cx, word ptr [edi + 2]
cmp cx, word ptr [esp + 012h]
jne short loc_42fd2c
lea edx, [esp + 014h]
push edx
lea ecx, [esi + 0394h]
call near ptr sub_420920
test al, al
db 0Fh,085h,05Ch,02h,00h,00h ; jne 0x42ff88
loc_42fd2c:
lea eax, [esp + 014h]
lea ebx, [esi + 0398h]
push eax
mov ecx, ebx
call near ptr sub_420920
test al, al
je short loc_42fd56
lea ecx, [esp + 010h]
push ecx
mov ecx, edi
call near ptr sub_420920
test al, al
db 0Fh,085h,032h,02h,00h,00h ; jne 0x42ff88
loc_42fd56:
lea edx, [esp + 010h]
push edx
mov ecx, ebx
call near ptr sub_420920
test al, al
je short loc_42fd7a
lea eax, [esp + 014h]
push eax
mov ecx, edi
call near ptr sub_420920
test al, al
db 0Fh,085h,0Eh,02h,00h,00h ; jne 0x42ff88
loc_42fd7a:
lea ecx, [esp + 010h]
push ecx
mov ecx, edi
call near ptr sub_420920
test al, al
db 0Fh,085h,0FAh,01h,00h,00h ; jne 0x42ff88
lea edx, [esp + 010h]
push edx
mov ecx, ebx
call near ptr sub_420920
test al, al
db 0Fh,085h,0E6h,01h,00h,00h ; jne 0x42ff88
mov cl, byte ptr [esi + 03C5h]
inc cl
mov al, cl
cmp al, 4
mov byte ptr [esi + 03C5h], cl
db 0Fh,086h,0D5h,01h,00h,00h ; jbe 0x42ff8f
movsx eax, byte ptr [esi + 03BAh]
add eax, -2
cmp eax, 03Bh
db 077h,070h ; ja 0x42fe39
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x42ffec]
dd offset loc_42ffec
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x42ffdc]
dd offset loc_42ffdc
loc_42fdd7:
lea ecx, [esp + 028h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov ebx, dword ptr [eax + 8]
add esp, 8
mov dword ptr [esp + 01Ch], edx
jmp short loc_42fe41
loc_42fdf4:
lea eax, [esi + 03ECh]
mov ecx, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov ebx, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
jmp short loc_42fe41
loc_42fe08:
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42fe27
mov edx, dword ptr [ecx + 030h]
mov ebp, dword ptr [ecx + 034h]
mov ebx, dword ptr [ecx + 038h]
lea eax, [ecx + 030h]
mov dword ptr [esp + 01Ch], edx
jmp short loc_42fe41
loc_42fe27:
mov edx, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
mov ebx, dword ptr [eax + 0Ch]
add eax, 4
mov dword ptr [esp + 01Ch], edx
jmp short loc_42fe41
loc_42fe39:
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 020h]
loc_42fe41:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42fe4d
add eax, 030h
jmp short loc_42fe50
loc_42fe4d:
lea eax, [esi + 4]
loc_42fe50:
cmp word ptr [esi + 022h], 021Bh
mov edx, dword ptr [edi]
push 0
sete cl
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 03DBh]
push edx
shr cl, 6
lea edx, [esp + 024h]
and ecx, 0FFFFFF01h
push ecx
push 0497423FEh
push 0
push 0497423FEh
push edx
push 0
lea ecx, [esp + 05Ch]
push ecx
mov ecx, dword ptr [esp + 044h]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 0
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_85900c]
fnstsw ax
test ah, 5
jp near ptr loc_42ff88
cmp word ptr [esp + 038h], 2
jl near ptr loc_42ff88
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push esi
mov dword ptr [edi], ecx
mov dword ptr [esi + 0394h], edx
call near ptr sub_42b470
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_42ff08
add eax, 030h
jmp short loc_42ff0b
loc_42ff08:
lea eax, [esi + 4]
loc_42ff0b:
cmp word ptr [esi + 022h], 021Bh
mov edx, dword ptr [edi]
push 0
sete cl
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 03DBh]
push edx
shr cl, 6
lea edx, [esi + 0418h]
and ecx, 0FFFFFF01h
push ecx
push 0497423FEh
push 0
push 0497423FEh
push 0
push 8
push edx
lea ecx, [esi + 03F8h]
push ecx
mov ecx, dword ptr [esp + 048h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 0
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
mov ecx, edi
call near ptr sub_41b950
loc_42ff88:
mov byte ptr [esi + 03C5h], 0
loc_42ff8f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
nop
loc_42ff98:
dd offset loc_42fc9d
dd offset loc_42ff88
loc_42ffa0:
db 00h,01h,00h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,00h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h
db 01h,01h,00h,01h,00h,01h,01h,01h,01h,01h,01h,00h
loc_42ffdc:
dd offset loc_42fdd7
dd offset loc_42fdf4
dd offset loc_42fe08
dd offset loc_42fe39
loc_42ffec:
db 00h,03h,00h,03h,03h,03h,01h,03h,03h,03h,03h,03h,03h,02h,03h,02h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h
db 03h,03h,02h,03h,02h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
