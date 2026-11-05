.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_7af471:near
public sub_7af4cf
public loc_7af4e5
public loc_7af4ff
public loc_7af50c
public loc_7af513
public loc_7af534
public loc_7af548
public loc_7af550
public loc_7af554
public loc_7af567
public loc_7af572
public loc_7af57d
public loc_7af585
public loc_7af58d
public loc_7af595
public loc_7af59d
public loc_7af5a5
public loc_7af5ad
public loc_7af5b5
public loc_7af5bd
public loc_7af5c5
public loc_7af5cd
public loc_7af5d5
public loc_7af5dd
public loc_7af5e5
public loc_7af5ed
public loc_7af5f5
public loc_7af5fd
public loc_7af601
public loc_7af62f
public loc_7af658
public loc_7af684
public loc_7af6f2
public loc_7af700
public loc_7af70d
public loc_7af722
public loc_7af726
public loc_7af728
public loc_7af72d
.text segment byte public use32 'CODE'
sub_7af4cf:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
xor ebx, ebx
cmp dword ptr [ebp + 014h], ebx
je short loc_7af50c
mov ecx, dword ptr [ebp + 010h]
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
loc_7af4e5:
mov eax, dword ptr [esi + 4]
dec eax
db 0Fh,084h,040h,01h,00h,00h ; je 0x7af62f
sub eax, 6
jne short loc_7af4ff
mov eax, dword ptr [esi + 014h]
mov esi, dword ptr [esi + 010h]
imul ecx, eax
jmp short loc_7af4e5
loc_7af4ff:
dec eax
je short loc_7af513
mov eax, 080004005h
db 0E9h,01Ah,02h,00h,00h ; jmp 0x7af726
loc_7af50c:
xor eax, eax
db 0E9h,015h,02h,00h,00h ; jmp 0x7af728
loc_7af513:
xor eax, eax
lea edi, [ebp - 010h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [esi + 010h]
sub eax, ebx
je short loc_7af550
dec eax
je short loc_7af548
dec eax
je short loc_7af534
dec eax
jne short loc_7af554
mov word ptr [ebp - 010h], 4
jmp short loc_7af554
loc_7af534:
mov eax, dword ptr [esi + 020h]
shr eax, 0Ah
not al
and eax, 1
or eax, 2
mov word ptr [ebp - 010h], ax
jmp short loc_7af554
loc_7af548:
mov word ptr [ebp - 010h], 1
jmp short loc_7af554
loc_7af550:
mov word ptr [ebp - 010h], bx
loc_7af554:
mov eax, dword ptr [esi + 014h]
cmp eax, 01Ch
db 0Fh,087h,09Dh,00h,00h,00h ; ja 0x7af5fd
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7af72d]
dd offset loc_7af72d
loc_7af567:
mov word ptr [ebp - 0Eh], 1
jmp near ptr loc_7af601
loc_7af572:
mov word ptr [ebp - 0Eh], 3
jmp near ptr loc_7af601
loc_7af57d:
mov word ptr [ebp - 0Eh], 2
jmp short loc_7af601
loc_7af585:
mov word ptr [ebp - 0Eh], 4
jmp short loc_7af601
loc_7af58d:
mov word ptr [ebp - 0Eh], 5
jmp short loc_7af601
loc_7af595:
mov word ptr [ebp - 0Eh], 6
jmp short loc_7af601
loc_7af59d:
mov word ptr [ebp - 0Eh], 7
jmp short loc_7af601
loc_7af5a5:
mov word ptr [ebp - 0Eh], 8
jmp short loc_7af601
loc_7af5ad:
mov word ptr [ebp - 0Eh], 9
jmp short loc_7af601
loc_7af5b5:
mov word ptr [ebp - 0Eh], 0Ah
jmp short loc_7af601
loc_7af5bd:
mov word ptr [ebp - 0Eh], 0Bh
jmp short loc_7af601
loc_7af5c5:
mov word ptr [ebp - 0Eh], 0Ch
jmp short loc_7af601
loc_7af5cd:
mov word ptr [ebp - 0Eh], 0Dh
jmp short loc_7af601
loc_7af5d5:
mov word ptr [ebp - 0Eh], 0Eh
jmp short loc_7af601
loc_7af5dd:
mov word ptr [ebp - 0Eh], 0Fh
jmp short loc_7af601
loc_7af5e5:
mov word ptr [ebp - 0Eh], 010h
jmp short loc_7af601
loc_7af5ed:
mov word ptr [ebp - 0Eh], 011h
jmp short loc_7af601
loc_7af5f5:
mov word ptr [ebp - 0Eh], 012h
jmp short loc_7af601
loc_7af5fd:
mov word ptr [ebp - 0Eh], bx
loc_7af601:
mov ax, word ptr [esi + 018h]
push dword ptr [ebp + 014h]
mov word ptr [ebp - 0Ch], ax
mov ax, word ptr [esi + 01Ch]
push 2
mov word ptr [ebp - 0Ah], ax
push 010h
lea eax, [ebp - 010h]
mov word ptr [ebp - 8], cx
mov ecx, dword ptr [ebp + 8]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, ebx
jmp near ptr loc_7af722
loc_7af62f:
xor eax, eax
lea edi, [ebp - 010h]
stosd
stosd
stosd
stosd
push esi
mov word ptr [ebp - 010h], 5
mov word ptr [ebp - 0Eh], bx
mov word ptr [ebp - 0Ch], 1
call near ptr sub_7af471
mov word ptr [ebp - 0Ah], ax
mov word ptr [ebp - 8], cx
mov eax, esi
loc_7af658:
inc word ptr [ebp - 6]
mov eax, dword ptr [eax + 0Ch]
cmp eax, ebx
jne short loc_7af658
movzx eax, word ptr [ebp - 6]
shl eax, 3
push eax
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
mov dword ptr [ebp + 010h], ebx
jne short loc_7af684
mov eax, 08007000Eh
jmp near ptr loc_7af726
loc_7af684:
mov eax, dword ptr [esi + 8]
mov edi, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [ebp + 8]
push ebx
push 7
push -1
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp + 0Ch], eax
jl short loc_7af6f2
lea eax, [ebx + 4]
push eax
push 1
push dword ptr [edi + 020h]
push dword ptr [ebp + 8]
db 0E8h,019h,0FEh,0FFh,0FFh ; call 0x7af4cf
mov edi, eax
test edi, edi
jl short loc_7af700
mov esi, dword ptr [esi + 0Ch]
add ebx, 8
test esi, esi
jne short loc_7af684
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp - 4]
push eax
movzx eax, word ptr [ebp - 6]
push 2
shl eax, 3
push eax
push dword ptr [ebp + 010h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
push dword ptr [ebp + 010h]
mov esi, eax
call near ptr _ZdlPv
test esi, esi
pop ecx
jge short loc_7af70d
mov eax, esi
jmp short loc_7af726
loc_7af6f2:
push dword ptr [ebp + 010h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp + 0Ch]
pop ecx
jmp short loc_7af726
loc_7af700:
push dword ptr [ebp + 010h]
call near ptr _ZdlPv
pop ecx
mov eax, edi
jmp short loc_7af726
loc_7af70d:
push dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 8]
push 2
push 010h
lea eax, [ebp - 010h]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
loc_7af722:
jl short loc_7af726
xor eax, eax
loc_7af726:
pop edi
pop esi
loc_7af728:
pop ebx
leave
ret 010h
loc_7af72d:
dd offset loc_7af567
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af57d
dd offset loc_7af572
dd offset loc_7af572
dd offset loc_7af572
dd offset loc_7af572
dd offset loc_7af57d
dd offset loc_7af585
dd offset loc_7af58d
dd offset loc_7af595
dd offset loc_7af59d
dd offset loc_7af5a5
dd offset loc_7af5ad
dd offset loc_7af5b5
dd offset loc_7af5bd
dd offset loc_7af5c5
dd offset loc_7af5cd
dd offset loc_7af5d5
dd offset loc_7af5dd
dd offset loc_7af5e5
dd offset loc_7af5ed
dd offset loc_7af5f5
.text ends
end
