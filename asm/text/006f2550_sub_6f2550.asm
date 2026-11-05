.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fZero:byte
extern unk_858628:byte
extern unk_8d393c:byte
extern unk_8d3940:byte
public sub_6f2550
public loc_6f25c9
public loc_6f25da
public loc_6f25e7
public loc_6f2644
public loc_6f2649
public loc_6f264e
public loc_6f266d
public loc_6f2683
public loc_6f2688
public loc_6f26a3
public loc_6f26c3
public loc_6f2700
.text segment byte public use32 'CODE'
sub_6f2550:
push ebx
push esi
mov esi, ecx
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
fld dword ptr [esi + 0748h]
fcomp dword ptr ds:[fZero]
mov bl, al
fnstsw ax
test ah, 041h
jp short loc_6f25c9
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [esi + 07C8h], bl
mov dword ptr [esi + 0648h], eax
mov dword ptr [esi + 064Ch], ecx
mov edx, dword ptr ds:[unk_8d3940]
mov dword ptr [esi + 0748h], edx
mov word ptr [esi + 0644h], 1
pop esi
pop ebx
ret 0Ch
loc_6f25c9:
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
lea edi, [eax + 030h]
jne short loc_6f2644
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_6f25da:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6f2649
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_6f25e7:
fld dword ptr [eax + 4]
fsub dword ptr [esi + 064Ch]
fld dword ptr [ecx + 4]
fsub dword ptr [esi + 064Ch]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [esi + 0648h]
fld dword ptr [edi]
fsub dword ptr [esi + 0648h]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr ds:[unk_8d393c]
fmul dword ptr ds:[unk_8d393c]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_6f2700
test byte ptr [esi + 036h], 0F8h
jne short loc_6f264e
xor eax, eax
mov ax, word ptr [esi + 0644h]
db 066h,03Dh,01Fh,00h ; cmp ax, 0x1f
jb short loc_6f2683
mov eax, 01Fh
jmp short loc_6f2688
loc_6f2644:
lea edx, [eax + 030h]
jmp short loc_6f25da
loc_6f2649:
add eax, 030h
jmp short loc_6f25e7
loc_6f264e:
cmp byte ptr [esi + 04A4h], 2
jne short loc_6f266d
xor eax, eax
mov ax, word ptr [esi + 0644h]
db 066h,03Dh,014h,00h ; cmp ax, 0x14
jb short loc_6f2683
mov eax, 014h
jmp short loc_6f2688
loc_6f266d:
xor eax, eax
mov ax, word ptr [esi + 0644h]
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
jb short loc_6f2683
mov eax, 0Fh
jmp short loc_6f2688
loc_6f2683:
test ax, ax
jbe short loc_6f26c3
loc_6f2688:
movzx edx, ax
push ebp
lea edi, [edx + esi*1 + 07C8h]
lea ecx, [esi + edx*4 + 0748h]
lea eax, [esi + edx*8 + 064Ch]
mov ebp, edx
loc_6f26a3:
mov edx, dword ptr [eax - 0Ch]
mov dword ptr [eax - 4], edx
mov edx, dword ptr [eax - 8]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx - 4]
mov dword ptr [ecx], edx
mov dl, byte ptr [edi - 1]
sub eax, 8
sub ecx, 4
mov byte ptr [edi], dl
dec edi
dec ebp
jne short loc_6f26a3
pop ebp
loc_6f26c3:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 0648h], eax
xor eax, eax
mov ax, word ptr [esi + 0644h]
db 066h,03Dh,020h,00h ; cmp ax, 0x20
mov dword ptr [esi + 064Ch], ecx
mov edx, dword ptr ds:[unk_8d3940]
mov dword ptr [esi + 0748h], edx
mov byte ptr [esi + 07C8h], bl
jae short loc_6f2700
inc eax
mov word ptr [esi + 0644h], ax
loc_6f2700:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
