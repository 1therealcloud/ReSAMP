.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c17Shop_AddShelfInfoEiii:near
extern _ZN10Interior_c9AddGotoPtEiiff:near
extern __ftol2:near
extern _rand:near
extern sub_599dc0:near
extern unk_858628:byte
extern unk_858b14:byte
public _ZN10Interior_c18Shop_FurnishAislesEv
public loc_59a601
public loc_59a632
public loc_59a63e
public loc_59a64d
public loc_59a65f
public loc_59a680
public loc_59a6a0
public loc_59a6b0
public loc_59a6ce
public loc_59a6e0
public loc_59a6f5
public loc_59a738
public loc_59a751
public loc_59a77f
.text segment byte public use32 'CODE'
_ZN10Interior_c18Shop_FurnishAislesEv:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
movzx ebx, byte ptr [eax + 2]
push edi
movzx edi, byte ptr [eax + 3]
sub edi, 4
sub ebx, 6
test ebx, ebx
lea ebp, [edi - 3]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 020h], ebp
jle near ptr loc_59a77f
test ebp, ebp
jle near ptr loc_59a77f
push 0BF000000h
push 0BF000000h
push 3
push 2
call near ptr _ZN10Interior_c9AddGotoPtEiiff
push 03F000000h
push 0BF000000h
inc edi
push edi
push 2
mov ecx, esi
mov dword ptr [esp + 02Ch], edi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
test ebx, ebx
mov dword ptr [esp + 010h], 0
jle near ptr loc_59a751
loc_59a601:
mov edi, 4
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 032h
jle short loc_59a632
xor ebx, ebx
jmp short loc_59a64d
loc_59a632:
cmp eax, 019h
jle short loc_59a63e
mov ebx, 3
jmp short loc_59a64d
loc_59a63e:
xor ebx, ebx
cmp eax, 0Ah
setle bl
dec ebx
and ebx, 0FFFFFFFDh
add ebx, 9
loc_59a64d:
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 080000003h
jns short loc_59a65f
dec eax
or eax, 0FFFFFFFCh
inc eax
loc_59a65f:
jne short loc_59a6a0
mov eax, dword ptr [esp + 018h]
dec eax
cmp ecx, eax
je near ptr loc_59a738
test ebp, ebp
jle near ptr loc_59a738
mov dword ptr [esp + 014h], ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59a680:
mov eax, dword ptr [esp + 010h]
push 3
push edi
add eax, 3
push eax
push ebx
mov ecx, esi
call near ptr sub_599dc0
add edi, eax
dec dword ptr [esp + 014h]
jne short loc_59a680
jmp near ptr loc_59a738
loc_59a6a0:
cmp eax, 1
jne short loc_59a6ce
test ebp, ebp
jle near ptr loc_59a738
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_59a6b0:
mov eax, dword ptr [esp + 010h]
push 1
push edi
add eax, 3
push eax
push ebx
mov ecx, esi
call near ptr sub_599dc0
add edi, eax
dec ebp
jne short loc_59a6b0
mov ebp, dword ptr [esp + 020h]
jmp short loc_59a738
loc_59a6ce:
cmp eax, 2
jne short loc_59a6f5
xor edi, edi
test ebp, ebp
jle short loc_59a738
lea ebx, [ecx + 3]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_59a6e0:
push 3
lea ecx, [edi + 4]
push ecx
push ebx
mov ecx, esi
call near ptr _ZN10Interior_c17Shop_AddShelfInfoEiii
inc edi
cmp edi, ebp
jl short loc_59a6e0
jmp short loc_59a738
loc_59a6f5:
cmp eax, 3
jne short loc_59a738
push 0
push eax
push ebp
push 1
lea edi, [ecx + 3]
push 4
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0BF000000h
push 0BF000000h
push 3
push edi
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
mov edx, dword ptr [esp + 01Ch]
push 03F000000h
push 0BF000000h
push edx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
loc_59a738:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_59a601
mov edi, dword ptr [esp + 01Ch]
loc_59a751:
mov ebx, dword ptr [esp + 010h]
push 0BF000000h
push 03F000000h
push 3
add ebx, 3
push ebx
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
push 03F000000h
push 03F000000h
push edi
push ebx
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
loc_59a77f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
