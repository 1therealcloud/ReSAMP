.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDesc18SetTextureAndModelEjji:near
extern _ZN15CPedClothesDesc8SetModelEji:near
extern sub_5a7f30:near
extern unk_bc12fc:byte
extern unk_bc1300:byte
extern unk_bc1304:byte
public _ZN15CClothesBuilder21PreprocessClothesDescER15CPedClothesDescb
public loc_5a44f0
public loc_5a4513
public loc_5a4515
public loc_5a4526
public loc_5a453b
public loc_5a4550
public loc_5a4561
public loc_5a456f
public loc_5a4571
public loc_5a4582
public loc_5a4597
public loc_5a45a5
public loc_5a45b6
public loc_5a45c1
public loc_5a45da
public loc_5a4607
public loc_5a4620
public loc_5a4633
public loc_5a4637
public loc_5a4638
public loc_5a4640
public loc_5a464d
public loc_5a4650
public loc_5a466a
public loc_5a4670
public loc_5a468d
public loc_5a46b1
public loc_5a46e0
public loc_5a46f3
public loc_5a4714
public loc_5a471d
public loc_5a4743
public loc_5a4753
public loc_5a475a
public loc_5a4772
public loc_5a4778
public loc_5a4798
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder21PreprocessClothesDescER15CPedClothesDescb:
sub esp, 03Ch
push ebp
push edi
or eax, 0FFFFFFFFh
mov ecx, 8
lea edi, [esp + 024h]
rep stosd
mov eax, dword ptr ds:[unk_bc12fc]
xor ebp, ebp
test eax, eax
db 0Fh,086h,090h,02h,00h,00h ; jbe 0x5a4772
push ebx
push esi
mov esi, dword ptr [esp + 050h]
jmp short loc_5a44f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a44f0:
mov eax, dword ptr [ebp*4 + unk_bc1300]
or edx, 0FFFFFFFFh
inc ebp
cmp eax, 7
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], edx
db 0Fh,087h,02Ch,01h,00h,00h ; ja 0x5a4638
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5a4778]
dd offset loc_5a4778
loc_5a4513:
xor eax, eax
loc_5a4515:
cmp dword ptr [esp + eax*4 + 02Ch], edx
je short loc_5a4526
inc eax
cmp eax, 8
jl short loc_5a4515
jmp near ptr loc_5a4638
loc_5a4526:
mov ecx, dword ptr [ebp*4 + unk_bc1300]
mov dword ptr [esp + eax*4 + 02Ch], ecx
mov byte ptr [esp + eax*1 + 024h], 1
jmp near ptr loc_5a4637
loc_5a453b:
mov ecx, dword ptr [ebp*4 + unk_bc1300]
inc ebp
mov dword ptr [esp + 010h], ecx
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5a4550:
cmp dword ptr [esp + eax*4 + 02Ch], ecx
je short loc_5a4561
inc eax
cmp eax, 8
jl short loc_5a4550
jmp near ptr loc_5a4638
loc_5a4561:
mov dword ptr [esp + eax*4 + 02Ch], edx
mov byte ptr [esp + eax*1 + 024h], 1
jmp near ptr loc_5a4638
loc_5a456f:
xor eax, eax
loc_5a4571:
cmp dword ptr [esp + eax*4 + 02Ch], edx
je short loc_5a4582
inc eax
cmp eax, 8
jl short loc_5a4571
jmp near ptr loc_5a4638
loc_5a4582:
mov edx, dword ptr [ebp*4 + unk_bc1300]
mov dword ptr [esp + eax*4 + 02Ch], edx
mov byte ptr [esp + eax*1 + 024h], 0
jmp near ptr loc_5a4637
loc_5a4597:
mov ecx, dword ptr [ebp*4 + unk_bc1300]
inc ebp
mov dword ptr [esp + 010h], ecx
xor eax, eax
loc_5a45a5:
cmp dword ptr [esp + eax*4 + 02Ch], ecx
je short loc_5a45b6
inc eax
cmp eax, 8
jl short loc_5a45a5
jmp near ptr loc_5a4638
loc_5a45b6:
mov dword ptr [esp + eax*4 + 02Ch], edx
mov byte ptr [esp + eax*1 + 024h], 0
jmp short loc_5a4638
loc_5a45c1:
mov eax, dword ptr [ebp*4 + unk_bc1300]
mov ecx, dword ptr [ebp*4 + unk_bc1304]
inc ebp
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], ecx
jmp short loc_5a4637
loc_5a45da:
mov edx, dword ptr [ebp*4 + unk_bc1300]
mov eax, dword ptr [ebp*4 + unk_bc1304]
inc ebp
mov ecx, dword ptr [ebp*4 + unk_bc1304]
inc ebp
inc ebp
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ebp*4 + unk_bc1300]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
jmp short loc_5a4633
loc_5a4607:
mov eax, dword ptr [ebp*4 + unk_bc1300]
mov ecx, dword ptr [ebp*4 + unk_bc1304]
inc ebp
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 01Ch], ecx
jmp short loc_5a4637
loc_5a4620:
mov edx, dword ptr [ebp*4 + unk_bc1300]
mov eax, dword ptr [ebp*4 + unk_bc1304]
inc ebp
mov dword ptr [esp + 010h], edx
loc_5a4633:
mov dword ptr [esp + 014h], eax
loc_5a4637:
inc ebp
loc_5a4638:
xor ebx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a4640:
mov eax, dword ptr [esp + 014h]
cmp eax, -1
mov edi, ebx
je short loc_5a464d
mov edi, eax
loc_5a464d:
xor eax, eax
nop
loc_5a4650:
mov ecx, dword ptr [esp + eax*4 + 02Ch]
cmp ecx, -1
je short loc_5a466a
xor edx, edx
cmp dword ptr [esi + edi*4], ecx
movzx ecx, byte ptr [esp + eax*1 + 024h]
sete dl
cmp edx, ecx
je short loc_5a4670
loc_5a466a:
inc eax
cmp eax, 8
jl short loc_5a4650
loc_5a4670:
cmp eax, 8
db 0Fh,085h,0E1h,00h,00h,00h ; jne 0x5a475a
mov eax, dword ptr [esp + 020h]
cmp eax, 3
db 0Fh,087h,0D4h,00h,00h,00h ; ja 0x5a475a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5a4798]
dd offset loc_5a4798
loc_5a468d:
mov al, byte ptr [esp + 054h]
test al, al
je near ptr loc_5a475a
mov edx, dword ptr [esp + 010h]
cmp dword ptr [esi + ebx*4], edx
jne near ptr loc_5a475a
mov eax, dword ptr [esp + 018h]
push ebx
push eax
jmp near ptr loc_5a4753
loc_5a46b1:
mov ecx, dword ptr [esp + 010h]
cmp dword ptr [esi + ebx*4], ecx
jne near ptr loc_5a475a
mov eax, dword ptr [esp + 014h]
cmp eax, 2
je short loc_5a4714
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
jne short loc_5a46e0
push eax
call near ptr sub_5a7f30
mov edx, dword ptr [esi + eax*4 + 028h]
add esp, 4
mov dword ptr [esp + 01Ch], edx
loc_5a46e0:
mov eax, dword ptr [esp + 018h]
test eax, eax
jne short loc_5a46f3
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + eax*4]
mov dword ptr [esp + 018h], ecx
loc_5a46f3:
mov edx, dword ptr [esp + 014h]
push edx
call near ptr sub_5a7f30
mov ecx, dword ptr [esp + 020h]
add esp, 4
push eax
mov eax, dword ptr [esp + 01Ch]
push eax
push ecx
mov ecx, esi
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
jmp short loc_5a475a
loc_5a4714:
mov edx, dword ptr [esp + 018h]
push 2
push edx
jmp short loc_5a4753
loc_5a471d:
mov eax, dword ptr [esp + 010h]
cmp dword ptr [esi + ebx*4], eax
jne short loc_5a475a
push ebx
call near ptr sub_5a7f30
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
add esp, 4
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
jmp short loc_5a475a
loc_5a4743:
mov eax, dword ptr [esp + 010h]
cmp dword ptr [esi + ebx*4], eax
jne short loc_5a475a
mov ecx, dword ptr [esp + 014h]
push ecx
push 0
loc_5a4753:
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEji
loc_5a475a:
inc ebx
cmp ebx, 0Ah
db 0Fh,08Ch,0DCh,0FEh,0FFh,0FFh ; jl 0x5a4640
cmp ebp, dword ptr ds:[unk_bc12fc]
db 0Fh,082h,080h,0FDh,0FFh,0FFh ; jb 0x5a44f0
pop esi
pop ebx
loc_5a4772:
pop edi
pop ebp
add esp, 03Ch
ret
loc_5a4778:
dd offset loc_5a45c1
dd offset loc_5a45da
dd offset loc_5a4607
dd offset loc_5a4620
dd offset loc_5a453b
dd offset loc_5a4513
dd offset loc_5a4597
dd offset loc_5a456f
loc_5a4798:
dd offset loc_5a468d
dd offset loc_5a46b1
dd offset loc_5a471d
dd offset loc_5a4743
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
