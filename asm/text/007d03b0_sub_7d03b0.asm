.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __setjmp3:near
extern a1_0_12_0:byte
extern aApplicationMus:byte
extern aIncompatibleLi:byte
extern sub_7d0df0:near
extern sub_7d2c20:near
extern sub_7d34f0:near
extern sub_7d3670:near
extern sub_7dead0:near
extern sub_7deb60:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7ded30:near
extern unk_8830ca:byte
public sub_7d03b0
public loc_7d03d7
public loc_7d0412
public loc_7d044a
public loc_7d0454
public loc_7d0481
public loc_7d048b
public loc_7d0499
public loc_7d04af
public loc_7d04c4
.text segment byte public use32 'CODE'
sub_7d03b0:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 01Ch]
push ebx
push esi
push edi
push eax
push ecx
push 1
call near ptr sub_7dead0
add esp, 0Ch
mov dword ptr [ebp - 4], eax
test eax, eax
jne short loc_7d03d7
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d03d7:
push 0
push eax
call near ptr __setjmp3
mov esi, dword ptr [ebp - 4]
add esp, 8
test eax, eax
je short loc_7d0412
mov edx, dword ptr [esi + 0ACh]
push edx
push esi
call near ptr sub_7dec70
push esi
mov dword ptr [esi + 0ACh], 0
call near ptr sub_7deb60
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d0412:
mov eax, dword ptr [ebp + 020h]
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 018h]
push eax
push ecx
push edx
push esi
call near ptr sub_7ded30
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp + 0Ch]
push eax
push ecx
push edx
push esi
call near ptr sub_7d3670
mov edi, dword ptr [ebp + 8]
mov eax, offset a1_0_12_0
mov ecx, edi
add esp, 020h
sub ecx, eax
mov edx, 020000h
loc_7d044a:
mov bl, byte ptr [ecx + eax*1]
cmp bl, byte ptr [eax]
je short loc_7d0454
or dword ptr [esi + 06Ch], edx
loc_7d0454:
mov bl, byte ptr [eax]
inc eax
test bl, bl
jne short loc_7d044a
test dword ptr [esi + 06Ch], edx
je short loc_7d04c4
test edi, edi
je short loc_7d048b
mov al, byte ptr [edi]
mov cl, byte ptr ds:[a1_0_12_0]
db 03Ah,0C1h ; cmp al, cl
jne short loc_7d048b
cmp al, 031h
jne short loc_7d0481
mov cl, byte ptr [edi + 2]
mov dl, byte ptr ds:[unk_8830ca]
db 03Ah,0CAh ; cmp cl, dl
jne short loc_7d048b
loc_7d0481:
cmp al, 030h
jne short loc_7d0499
cmp byte ptr [edi + 2], 039h
jge short loc_7d0499
loc_7d048b:
push offset aIncompatibleLi
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d0499:
cmp byte ptr [edi], 031h
jne short loc_7d04c4
cmp byte ptr [edi + 2], 030h
jne short loc_7d04c4
mov al, byte ptr [edi + 4]
cmp al, 032h
jl short loc_7d04af
cmp al, 036h
jne short loc_7d04c4
loc_7d04af:
mov al, byte ptr [edi + 5]
test al, al
jne short loc_7d04c4
push offset aApplicationMus
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d04c4:
push 02000h
push esi
mov dword ptr [esi + 0B0h], 02000h
call near ptr sub_7debd0
push 0
push 0
push 0
push esi
mov dword ptr [esi + 0ACh], eax
call near ptr sub_7d2c20
push 0
push 0
push 1
push 0
push esi
call near ptr sub_7d0df0
add esp, 02Ch
mov eax, esi
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
