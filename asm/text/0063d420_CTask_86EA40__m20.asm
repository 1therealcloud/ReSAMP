.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63d240:near
extern sub_64f1e0:near
public CTask_86EA40__m20
public loc_63d46c
public loc_63d484
public loc_63d4a7
public loc_63d4e3
public loc_63d4ec
public loc_63d4f5
public loc_63d4fe
public loc_63d505
public loc_63d532
public loc_63d548
public loc_63d578
public loc_63d57f
public loc_63d586
public loc_63d58b
public loc_63d592
public loc_63d597
public loc_63d5a5
public loc_63d5ac
.text segment byte public use32 'CODE'
CTask_86EA40__m20:
push esi
mov esi, ecx
mov al, byte ptr [esi + 028h]
mov ecx, dword ptr [esi + 8]
push edi
xor edi, edi
test al, al
mov eax, dword ptr [ecx]
je short loc_63d4a7
call dword ptr [eax + 010h]
cmp eax, 032Bh
jg short loc_63d484
je short loc_63d46c
cmp eax, 0C8h
db 0Fh,084h,049h,01h,00h,00h ; je 0x63d592
cmp eax, 0328h
db 0Fh,085h,051h,01h,00h,00h ; jne 0x63d5a5
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0330h
mov ecx, esi
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d46c:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0330h
mov ecx, esi
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d484:
sub eax, 032Ch
db 0Fh,085h,0F7h,00h,00h,00h ; jne 0x63d586
mov edx, dword ptr [esp + 0Ch]
push edx
push 0330h
mov ecx, esi
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d4a7:
call dword ptr [eax + 010h]
cmp eax, 032Bh
db 0Fh,08Fh,0CAh,00h,00h,00h ; jg 0x63d57f
db 0Fh,084h,0BDh,00h,00h,00h ; je 0x63d578
cmp eax, 0C8h
db 0Fh,084h,0CCh,00h,00h,00h ; je 0x63d592
cmp eax, 0328h
db 0Fh,085h,0D4h,00h,00h,00h ; jne 0x63d5a5
mov eax, dword ptr [esi + 010h]
add eax, -8
cmp eax, 3
db 077h,029h ; ja 0x63d505
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x63d5ac]
dd offset loc_63d5ac
loc_63d4e3:
mov dword ptr [esi + 014h], 8
jmp short loc_63d505
loc_63d4ec:
mov dword ptr [esi + 014h], 0Ah
jmp short loc_63d505
loc_63d4f5:
mov dword ptr [esi + 014h], 9
jmp short loc_63d505
loc_63d4fe:
mov dword ptr [esi + 014h], 0Bh
loc_63d505:
mov eax, dword ptr [esi + 014h]
cmp eax, 0Ah
mov ecx, dword ptr [esi + 0Ch]
jne short loc_63d548
mov eax, dword ptr [ecx + 0460h]
test eax, eax
mov ecx, esi
jne short loc_63d532
mov edx, dword ptr [esp + 0Ch]
push edx
push 032Ch
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d532:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d548:
push eax
push ecx
call near ptr sub_64f1e0
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + eax*4 + 0464h]
add esp, 8
test ecx, ecx
jne short loc_63d58b
mov eax, dword ptr [esp + 0Ch]
push eax
push 032Bh
mov ecx, esi
call near ptr sub_63d240
mov edi, eax
pop edi
pop esi
ret 4
loc_63d578:
mov eax, dword ptr [esp + 0Ch]
push eax
jmp short loc_63d597
loc_63d57f:
sub eax, 032Ch
je short loc_63d592
loc_63d586:
sub eax, 4
jne short loc_63d5a5
loc_63d58b:
mov ecx, dword ptr [esp + 0Ch]
push ecx
jmp short loc_63d597
loc_63d592:
mov edx, dword ptr [esp + 0Ch]
push edx
loc_63d597:
push 0516h
mov ecx, esi
call near ptr sub_63d240
mov edi, eax
loc_63d5a5:
mov eax, edi
pop edi
pop esi
ret 4
loc_63d5ac:
dd offset loc_63d4ec
dd offset loc_63d4fe
dd offset loc_63d4e3
dd offset loc_63d4f5
nop
nop
nop
nop
.text ends
end
