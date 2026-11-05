.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c16Office_PlaceDeskEiiiihi:near
extern __ftol2:near
extern _rand:near
extern sub_591920:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b18:byte
extern unk_85a708:byte
public _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii
public loc_59961b
public loc_599620
public loc_599647
public loc_599681
public loc_5996ab
public loc_5996c4
public loc_5996e0
public loc_5996fa
public loc_599717
public loc_599733
public loc_599746
public loc_59974d
public loc_599757
public loc_59975d
.text segment byte public use32 'CODE'
_ZN10Interior_c21Office_PlaceEdgeDesksEiiiii:
sub esp, 8
push ebx
push ebp
push edi
mov edi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85a708]
call near ptr __ftol2
mov ebx, 01Eh
sub ebx, eax
mov eax, dword ptr [esp + 024h]
cmp eax, 2
je short loc_59961b
test eax, eax
mov eax, 2
jne short loc_599620
loc_59961b:
mov eax, 1
loc_599620:
mov ebp, dword ptr [esp + 020h]
push 1
push eax
mov eax, dword ptr [esp + 024h]
push ebp
push eax
mov ecx, edi
call near ptr sub_591920
cmp eax, 1
jg short loc_599647
pop edi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret 014h
loc_599647:
cdq
push esi
sub eax, edx
mov esi, eax
sar esi, 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
mov ecx, 2
sub ecx, eax
cmp esi, ecx
jge short loc_599681
mov ecx, esi
jmp short loc_5996ab
loc_599681:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
mov ecx, 2
sub ecx, eax
loc_5996ab:
mov eax, dword ptr [esp + 014h]
xor esi, esi
cmp eax, ebx
jle short loc_5996c4
pop esi
pop edi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret 014h
loc_5996c4:
test ecx, ecx
jle near ptr loc_59975d
mov ebx, dword ptr [esp + 028h]
add ebx, -2
and ebx, 3
mov dword ptr [esp + 028h], ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5996e0:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jne short loc_5996fa
movsx edx, byte ptr [edi + 0791h]
push edx
push eax
push 046h
push ebx
lea eax, [ebp - 1]
push eax
jmp short loc_599746
loc_5996fa:
cmp eax, 3
jne short loc_599717
movsx eax, byte ptr [edi + 0791h]
mov edx, dword ptr [esp + 020h]
push eax
push 0
push 046h
push ebx
lea ecx, [esi + ebp*1]
push ecx
dec edx
jmp short loc_59974d
loc_599717:
cmp eax, 1
jne short loc_599733
movsx eax, byte ptr [edi + 0791h]
mov edx, dword ptr [esp + 020h]
push eax
push 0
push 046h
push ebx
lea ecx, [esi + ebp*1]
push ecx
jmp short loc_59974d
loc_599733:
cmp eax, 2
jne short loc_599757
movsx eax, byte ptr [edi + 0791h]
push eax
push 0
push 046h
push ebx
push ebp
loc_599746:
mov ecx, dword ptr [esp + 034h]
lea edx, [esi + ecx*1]
loc_59974d:
mov ecx, edi
push edx
call near ptr _ZN10Interior_c16Office_PlaceDeskEiiiihi
add esi, eax
loc_599757:
dec dword ptr [esp + 028h]
jne short loc_5996e0
loc_59975d:
lea eax, [esi + 1]
pop esi
pop edi
pop ebp
pop ebx
add esp, 8
ret 014h
db 090h,090h,090h,090h,090h,090h
.text ends
end
