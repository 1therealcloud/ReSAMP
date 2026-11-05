.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_859024:byte
public _ZN14CDamageManager17FuckCarCompletelyEb
public loc_6c2608
public loc_6c2620
public loc_6c2639
public loc_6c263e
public loc_6c2654
public loc_6c266a
public loc_6c266f
public loc_6c2684
.text segment byte public use32 'CODE'
_ZN14CDamageManager17FuckCarCompletelyEb:
mov al, byte ptr [esp + 4]
test al, al
push ebx
push esi
push edi
mov esi, ecx
jne short loc_6c2608
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859024]
call near ptr __ftol2
mov ecx, esi
sub ecx, eax
mov byte ptr [ecx + 5], 2
loc_6c2608:
mov edx, 04040404h
mov dword ptr [esi + 9], edx
mov word ptr [esi + 0Dh], dx
mov edi, 3
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6c2620:
mov ebx, dword ptr [esi + 014h]
shr ebx, 014h
and bl, 0Fh
cmp bl, 2
jne short loc_6c2639
call near ptr _rand
test al, 7
jne short loc_6c2654
jmp short loc_6c263e
loc_6c2639:
cmp bl, 3
je short loc_6c2654
loc_6c263e:
mov ecx, dword ptr [esi + 014h]
inc bl
movzx eax, bl
shl eax, 014h
and ecx, 0FF0FFFFFh
or eax, ecx
mov dword ptr [esi + 014h], eax
loc_6c2654:
mov bl, byte ptr [esi + 017h]
and bl, 0Fh
cmp bl, 2
jne short loc_6c266a
call near ptr _rand
test al, 7
jne short loc_6c2684
jmp short loc_6c266f
loc_6c266a:
cmp bl, 3
je short loc_6c2684
loc_6c266f:
mov eax, dword ptr [esi + 014h]
inc bl
movzx edx, bl
shl edx, 018h
and eax, 0F0FFFFFFh
or edx, eax
mov dword ptr [esi + 014h], edx
loc_6c2684:
dec edi
jne short loc_6c2620
xor eax, eax
pop edi
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 4], 0FAh
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
