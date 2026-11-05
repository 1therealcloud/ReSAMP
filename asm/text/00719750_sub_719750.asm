.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont20FindSubFontCharacterEch:near
extern _ZN5CFont4SizeE:byte
extern unk_c71981:byte
extern unk_c71a64:byte
extern unk_c71a7d:byte
extern unk_c71a94:byte
extern unk_c71a95:byte
extern unk_c71a9b:byte
public sub_719750
public loc_71975e
public loc_71977a
public loc_719782
public loc_719788
public loc_7197c8
.text segment byte public use32 'CODE'
sub_719750:
mov al, byte ptr [esp + 4]
cmp al, 03Fh
jne short loc_71975e
xor al, al
mov byte ptr [esp + 4], al
loc_71975e:
xor ecx, ecx
mov cl, byte ptr ds:[unk_c71a95]
test cl, cl
je short loc_71977a
mov eax, dword ptr [esp + 4]
push ecx
push eax
call near ptr _ZN5CFont20FindSubFontCharacterEch
add esp, 8
jmp short loc_719788
loc_71977a:
cmp al, 091h
jne short loc_719782
mov al, 040h
jmp short loc_719788
loc_719782:
cmp al, 09Bh
jbe short loc_719788
xor al, al
loc_719788:
mov cl, byte ptr ds:[unk_c71a7d]
test cl, cl
je short loc_7197c8
movzx ecx, byte ptr ds:[unk_c71a94]
imul ecx, ecx, 0D2h
movzx edx, al
movzx eax, byte ptr [ecx + edx*1 + _ZN5CFont4SizeE]
movsx ecx, byte ptr ds:[unk_c71a9b]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
fiadd dword ptr [esp + 4]
fmul dword ptr ds:[unk_c71a64]
ret
loc_7197c8:
movzx edx, byte ptr ds:[unk_c71a94]
movsx ecx, byte ptr ds:[unk_c71a9b]
imul edx, edx, 0D2h
movzx eax, byte ptr [edx + unk_c71981]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
fiadd dword ptr [esp + 4]
fmul dword ptr ds:[unk_c71a64]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
