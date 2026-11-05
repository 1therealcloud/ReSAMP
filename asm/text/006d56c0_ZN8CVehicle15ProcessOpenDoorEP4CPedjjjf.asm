.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_645630:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858ee8:byte
extern unk_859f60:byte
public _ZN8CVehicle15ProcessOpenDoorEP4CPedjjjf
public loc_6d56d9
public loc_6d56e0
public loc_6d56e7
public loc_6d56ee
public loc_6d56f5
public loc_6d56f9
public loc_6d572c
public loc_6d57b5
public loc_6d57e2
public loc_6d585a
public loc_6d5886
public loc_6d58ca
public loc_6d58f9
public loc_6d591f
public loc_6d5940
public loc_6d59a3
public loc_6d59b6
public loc_6d59d5
public loc_6d59f3
public loc_6d59ff
public loc_6d5a19
public loc_6d5a29
public loc_6d5a2d
public loc_6d5a58
public loc_6d5a83
public loc_6d5a90
public loc_6d5aaa
public loc_6d5aca
public loc_6d5ae8
public loc_6d5af4
public loc_6d5b15
public loc_6d5b31
public loc_6d5b9e
public loc_6d5baf
public loc_6d5bd1
public loc_6d5be9
public loc_6d5bfe
public loc_6d5c08
public loc_6d5c0f
public loc_6d5c11
public loc_6d5c13
public loc_6d5c21
public loc_6d5c28
public loc_6d5c38
public loc_6d5c60
public loc_6d5c84
public loc_6d5c8c
public loc_6d5ca8
public loc_6d5cb0
public loc_6d5ccc
public loc_6d5cd4
.text segment byte public use32 'CODE'
_ZN8CVehicle15ProcessOpenDoorEP4CPedjjjf:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
lea eax, [ebx - 8]
cmp eax, 3
push edi
mov esi, ecx
db 077h,023h ; ja 0x6d56f5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d5c28]
dd offset loc_6d5c28
loc_6d56d9:
mov edi, 2
jmp short loc_6d56f9
loc_6d56e0:
mov edi, 4
jmp short loc_6d56f9
loc_6d56e7:
mov edi, 3
jmp short loc_6d56f9
loc_6d56ee:
mov edi, 5
jmp short loc_6d56f9
loc_6d56f5:
mov edi, dword ptr [esp + 024h]
loc_6d56f9:
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 098h]
test al, al
db 0Fh,085h,015h,05h,00h,00h ; jne 0x6d5c21
mov eax, dword ptr [esp + 020h]
add eax, 0FFFFFE9Dh
cmp eax, 021h
db 0Fh,087h,03h,05h,00h,00h ; ja 0x6d5c21
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d5c60]
dd offset loc_6d5c60
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d5c38]
dd offset loc_6d5c38
loc_6d572c:
mov ecx, dword ptr [esi + 0384h]
lea edx, [esp + 0Ch]
push edx
movzx edx, byte ptr [ecx + 0DEh]
lea eax, [esp + 020h]
push eax
push 0
push edx
call near ptr dummy_645630
add esp, 010h
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6d57b5
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_6d57b5
fld dword ptr [esp + 024h]
mov eax, dword ptr [esi]
fsub dword ptr [esp + 01Ch]
push edi
fld dword ptr [esp + 010h]
mov ecx, esi
fsub dword ptr [esp + 020h]
fdivp st(1), st(0)
fstp dword ptr [esp + 028h]
call dword ptr [eax + 078h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
db 0Fh,08Ah,088h,04h,00h,00h ; jp 0x6d5c21
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esi]
push 1
push eax
push edi
push ebx
push ecx
mov ecx, esi
call dword ptr [edx + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d57b5:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
db 0Fh,084h,02Bh,02h,00h,00h ; je 0x6d59f3
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
db 0Fh,08Ah,046h,04h,00h,00h ; jp 0x6d5c21
push 0
db 0E9h,02Fh,04h,00h,00h ; jmp 0x6d5c11
loc_6d57e2:
mov eax, dword ptr [esi + 0384h]
lea ecx, [esp + 020h]
push ecx
movzx ecx, byte ptr [eax + 0DEh]
lea edx, [esp + 01Ch]
push edx
push 1
push ecx
call near ptr dummy_645630
add esp, 010h
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6d585a
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6d585a
fld dword ptr [esp + 024h]
mov edx, dword ptr [esi]
fsub dword ptr [esp + 018h]
push edi
fld dword ptr [esp + 024h]
mov ecx, esi
fsub dword ptr [esp + 01Ch]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 028h]
call dword ptr [edx + 078h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
db 0Fh,085h,0CCh,03h,00h,00h ; jne 0x6d5c21
db 0E9h,0BBh,02h,00h,00h ; jmp 0x6d5b15
loc_6d585a:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne near ptr loc_6d59b6
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push 1
push 0
push edi
push ebx
push ecx
mov ecx, esi
call dword ptr [eax + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d5886:
mov eax, dword ptr [esi + 0384h]
lea ecx, [esp + 0Ch]
push ecx
movzx ecx, byte ptr [eax + 0DEh]
lea edx, [esp + 020h]
push edx
push 2
push ecx
call near ptr dummy_645630
add esp, 010h
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6d58ca
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
db 0Fh,08Bh,01Eh,02h,00h,00h ; jnp 0x6d5ae8
loc_6d58ca:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
db 0Fh,085h,0A6h,01h,00h,00h ; jne 0x6d5a83
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push 1
push 03F800000h
push edi
push ebx
push ecx
mov ecx, esi
call dword ptr [eax + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d58f9:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6d591f
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
db 0Fh,08Bh,0B2h,02h,00h,00h ; jnp 0x6d5bd1
loc_6d591f:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
db 0Fh,085h,0CAh,02h,00h,00h ; jne 0x6d5bfe
push 1
push 03F800000h
db 0E9h,0D3h,02h,00h,00h ; jmp 0x6d5c13
loc_6d5940:
mov eax, dword ptr [esi + 0384h]
lea ecx, [esp + 020h]
push ecx
movzx ecx, byte ptr [eax + 0DEh]
lea edx, [esp + 01Ch]
push edx
push 3
push ecx
call near ptr dummy_645630
add esp, 010h
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6d59a3
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6d59a3
fld dword ptr [esp + 024h]
push 1
fsub dword ptr [esp + 01Ch]
push ecx
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 020h]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
db 0E9h,070h,02h,00h,00h ; jmp 0x6d5c13
loc_6d59a3:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
db 0Fh,084h,059h,02h,00h,00h ; je 0x6d5c0f
loc_6d59b6:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
db 0Fh,08Ah,058h,02h,00h,00h ; jp 0x6d5c21
push 1
push 03F800000h
db 0E9h,03Eh,02h,00h,00h ; jmp 0x6d5c13
loc_6d59d5:
mov eax, dword ptr [esp + 01Ch]
add eax, -058h
cmp eax, 019h
db 0Fh,087h,03Ch,02h,00h,00h ; ja 0x6d5c21
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d5c8c]
dd offset loc_6d5c8c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d5c84]
dd offset loc_6d5c84
loc_6d59f3:
push 1
push 03F800000h
db 0E9h,014h,02h,00h,00h ; jmp 0x6d5c13
loc_6d59ff:
mov eax, dword ptr [esp + 01Ch]
add eax, -058h
cmp eax, 019h
db 077h,01Eh ; ja 0x6d5a29
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d5cb0]
dd offset loc_6d5cb0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d5ca8]
dd offset loc_6d5ca8
loc_6d5a19:
fld dword ptr ds:[unk_858b1c]
mov dword ptr [esp + 01Ch], 03C23D70Ah
jmp short loc_6d5a2d
loc_6d5a29:
fld dword ptr [esp + 0Ch]
loc_6d5a2d:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6d5a58
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d5a58
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
fxch st(1)
db 0E9h,09Ch,00h,00h,00h ; jmp 0x6d5af4
loc_6d5a58:
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6d5a83
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push 1
push 03F800000h
push edi
push ebx
push ecx
mov ecx, esi
call dword ptr [eax + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d5a83:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
db 0E9h,078h,01h,00h,00h ; jmp 0x6d5c08
loc_6d5a90:
mov eax, dword ptr [esp + 01Ch]
add eax, -058h
cmp eax, 019h
db 077h,02Eh ; ja 0x6d5aca
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d5cd4]
dd offset loc_6d5cd4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d5ccc]
dd offset loc_6d5ccc
loc_6d5aaa:
mov dword ptr [esp + 01Ch], 03D4CCCCDh
mov dword ptr [esp + 0Ch], 03E4CCCCDh
mov dword ptr [esp + 018h], 03E99999Ah
mov dword ptr [esp + 020h], 03EF33333h
loc_6d5aca:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6d5b31
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6d5b31
loc_6d5ae8:
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
loc_6d5af4:
fsub dword ptr [esp + 01Ch]
mov edx, dword ptr [esi]
push edi
mov ecx, esi
fdivp st(1), st(0)
fstp dword ptr [esp + 028h]
call dword ptr [edx + 078h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_6d5c21
loc_6d5b15:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push 1
push ecx
push edi
push ebx
push edx
mov ecx, esi
call dword ptr [eax + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d5b31:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6d5b9e
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6d5b9e
fld dword ptr [esp + 024h]
mov eax, dword ptr [esi]
fsub dword ptr [esp + 018h]
push edi
fld dword ptr [esp + 024h]
mov ecx, esi
fsub dword ptr [esp + 01Ch]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 028h]
call dword ptr [eax + 078h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_6d5c21
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esi]
push 1
push eax
push edi
push ebx
push ecx
mov ecx, esi
call dword ptr [edx + 06Ch]
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d5b9e:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_6d5c21
jmp short loc_6d5c0f
loc_6d5baf:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6d5be9
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jp short loc_6d5be9
loc_6d5bd1:
fld dword ptr [esp + 024h]
push 1
fsub dword ptr ds:[unk_858b1c]
push ecx
fmul dword ptr ds:[unk_859f60]
fstp dword ptr [esp]
jmp short loc_6d5c13
loc_6d5be9:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
db 0Fh,084h,0F5h,0FDh,0FFh,0FFh ; je 0x6d59f3
loc_6d5bfe:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858b1c]
loc_6d5c08:
fnstsw ax
test ah, 5
jp short loc_6d5c21
loc_6d5c0f:
push 1
loc_6d5c11:
push 0
loc_6d5c13:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esi]
push edi
push ebx
push eax
mov ecx, esi
call dword ptr [edx + 06Ch]
loc_6d5c21:
pop edi
pop esi
pop ebx
pop ecx
ret 014h
loc_6d5c28:
dd offset loc_6d56e7
dd offset loc_6d56ee
dd offset loc_6d56d9
dd offset loc_6d56e0
loc_6d5c38:
dd offset loc_6d572c
dd offset loc_6d59d5
dd offset loc_6d57e2
dd offset loc_6d5886
dd offset loc_6d58f9
dd offset loc_6d5940
dd offset loc_6d59ff
dd offset loc_6d5a90
dd offset loc_6d5baf
dd offset loc_6d5c21
loc_6d5c60:
db 00h,00h,00h,00h,09h,09h,09h,09h,09h,01h,01h,01h,02h,02h,02h,02h
db 09h,09h,03h,03h,03h,03h,09h,04h,04h,05h,05h,05h,05h,06h,06h,07h
db 08h,08h,08Bh,0FFh
loc_6d5c84:
dd offset loc_6d59f3
dd offset loc_6d5c21
loc_6d5c8c:
db 00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 00h,01h,01h,00h,00h,01h,00h,01h,01h,00h,08Bh,0FFh
loc_6d5ca8:
dd offset loc_6d5a19
dd offset loc_6d5a29
loc_6d5cb0:
db 00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h
db 01h,01h,01h,00h,00h,01h,00h,01h,01h,00h,08Bh,0FFh
loc_6d5ccc:
dd offset loc_6d5aaa
dd offset loc_6d5aca
loc_6d5cd4:
db 00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h
db 01h,01h,01h,00h,00h,01h,00h,01h,01h,00h,090h,090h
.text ends
end
