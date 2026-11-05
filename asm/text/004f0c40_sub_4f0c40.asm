.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel20ConvertFromBytesToMSEj:near
extern g_numSoundChannelsUsed:byte
extern unk_859150:byte
extern unk_859154:byte
extern unk_859158:byte
extern unk_85915c:byte
extern unk_859390:byte
public sub_4f0c40
public loc_4f0c76
public loc_4f0c82
public loc_4f0c91
public loc_4f0cec
public loc_4f0d10
public loc_4f0d24
public loc_4f0d2b
public loc_4f0df6
public loc_4f0df8
public loc_4f0e04
public loc_4f0e49
public loc_4f0e52
public loc_4f0ea0
public loc_4f0ed7
public loc_4f0eec
.text segment byte public use32 'CODE'
sub_4f0c40:
sub esp, 030h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 048h]
xor esi, esi
cmp edi, esi
mov ebp, ecx
mov dword ptr [esp + 014h], esi
je near ptr loc_4f0df8
cmp word ptr [esp + 058h], si
je near ptr loc_4f0df8
mov eax, dword ptr [ebp + 8]
cmp eax, esi
lea ebx, [ebp + 8]
je short loc_4f0c76
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4f0c76:
mov eax, dword ptr [ebx]
cmp eax, esi
je short loc_4f0c82
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f0c82:
mov eax, dword ptr [ebp + 0Ch]
cmp eax, esi
mov dword ptr [ebx], esi
je short loc_4f0c91
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f0c91:
mov eax, dword ptr [esp + 044h]
mov cx, word ptr [esp + 04Ch]
mov dx, word ptr [esp + 050h]
mov dword ptr [ebp + 084h], eax
mov ax, word ptr [esp + 054h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [ebp + 0Ch], esi
mov dword ptr [ebp + 064h], esi
mov dword ptr [ebp + 068h], esi
mov byte ptr [ebp + 044h], 0
mov byte ptr [ebp + 060h], 0
mov byte ptr [ebp + 038h], 0
mov dword ptr [ebp + 06Ch], esi
mov dword ptr [ebp + 02Ch], edi
mov word ptr [ebp + 088h], cx
mov word ptr [ebp + 08Ch], dx
je short loc_4f0cec
movsx eax, ax
shl eax, 4
sar eax, 3
mov byte ptr [ebp + 044h], 1
mov dword ptr [ebp + 064h], eax
mov dword ptr [ebp + 068h], edi
loc_4f0cec:
mov al, byte ptr [ebp + 044h]
test al, al
je short loc_4f0d24
mov edx, dword ptr [ebp + 064h]
cmp edx, esi
je short loc_4f0d24
mov eax, dword ptr [ebp + 068h]
mov ecx, eax
sub ecx, edx
cmp eax, 05DC0h
mov dword ptr [ebp + 07Ch], ecx
jae short loc_4f0d10
mov eax, 05DC0h
loc_4f0d10:
xor edx, edx
div ecx
inc eax
mov dword ptr [ebp + 06Ch], eax
imul eax, ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [ebp + 024h], eax
jmp short loc_4f0d2b
loc_4f0d24:
mov dword ptr [esp + 024h], edi
mov dword ptr [ebp + 024h], edi
loc_4f0d2b:
mov edx, dword ptr ds:[unk_859150]
mov al, byte ptr [ebp + 08Ah]
xor ecx, ecx
test al, al
mov eax, dword ptr ds:[unk_859154]
sete cl
mov dword ptr [esp + 030h], edx
mov edx, dword ptr ds:[unk_85915c]
mov dword ptr [esp + 034h], eax
movzx eax, word ptr [esp + 058h]
lea ecx, [ecx*4 + 080B4h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr ds:[unk_859158]
lea edx, [eax + eax*1]
push esi
mov dword ptr [ebp + 04Fh], edx
mov dword ptr [esp + 03Ch], ecx
push ebx
lea ecx, [ebp + 047h]
mov dword ptr [ebp + 04Bh], eax
mov dword ptr [ebp + 040h], eax
mov dword ptr [ebp + 03Ch], eax
mov eax, dword ptr [ebp + 4]
lea edx, [esp + 024h]
push edx
mov dword ptr [esp + 034h], esi
mov dword ptr [esp + 028h], 024h
mov dword ptr [esp + 038h], ecx
mov word ptr [ebp + 057h], si
mov word ptr [ebp + 049h], 1
mov word ptr [ebp + 055h], 010h
mov word ptr [ebp + 053h], 2
mov word ptr [ecx], 1
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
test eax, eax
jl short loc_4f0df8
mov eax, dword ptr ds:[g_numSoundChannelsUsed]
push 2
push esi
push esi
lea edx, [esp + 024h]
push edx
inc eax
mov dword ptr ds:[g_numSoundChannelsUsed], eax
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [ebp + 02Ch]
push edx
push esi
push eax
call dword ptr [ecx + 02Ch]
test eax, eax
jge short loc_4f0e04
mov eax, dword ptr [ebx]
cmp eax, esi
je short loc_4f0df6
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f0df6:
mov dword ptr [ebx], esi
loc_4f0df8:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 030h
ret 018h
loc_4f0e04:
mov ecx, dword ptr [ebp + 064h]
cmp ecx, esi
mov esi, dword ptr [ebp + 084h]
jne short loc_4f0e52
mov ecx, edi
mov edi, dword ptr [esp + 010h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 048h]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 02Ch]
cmp edx, ecx
jae short loc_4f0e49
mov esi, dword ptr [esp + 010h]
sub ecx, edx
lea edi, [esi + edx*1]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_4f0e49:
mov byte ptr [ebp + 060h], 0
jmp near ptr loc_4f0eec
loc_4f0e52:
mov eax, dword ptr [ebp + 024h]
mov edx, dword ptr [esp + 010h]
sub eax, ecx
lea edi, [edx + eax*1]
mov dword ptr [esp + 014h], eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 07Ch]
mov eax, dword ptr [ebp + 064h]
xor edx, edx
div ecx
inc eax
mov word ptr [ebp + 080h], ax
movzx eax, ax
mov edx, eax
imul edx, ecx
mov ecx, dword ptr [ebp + 024h]
sub ecx, edx
mov dword ptr [ebp + 078h], ecx
mov ecx, dword ptr [ebp + 06Ch]
xor edx, edx
sub ecx, eax
je short loc_4f0ed7
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f0ea0:
mov ecx, dword ptr [ebp + 07Ch]
mov eax, dword ptr [ebp + 064h]
imul edi, ecx
mov esi, dword ptr [ebp + 084h]
add esi, eax
add edi, dword ptr [esp + 010h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
movzx ecx, word ptr [ebp + 080h]
mov eax, dword ptr [ebp + 06Ch]
inc edx
movzx edi, dx
sub eax, ecx
cmp edi, eax
jb short loc_4f0ea0
loc_4f0ed7:
mov ecx, dword ptr [ebp + 064h]
push ecx
mov ecx, ebp
call near ptr _ZN15CAEAudioChannel20ConvertFromBytesToMSEj
movsx edx, ax
mov dword ptr [ebp + 074h], edx
mov byte ptr [ebp + 060h], 1
loc_4f0eec:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
push 0
push 0
push edx
mov edx, dword ptr [esp + 01Ch]
push edx
push eax
call dword ptr [ecx + 04Ch]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 034h]
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax]
lea ecx, [ebp + 0Ch]
push ecx
push offset unk_859390
push eax
call dword ptr [edx]
mov ebx, dword ptr [ebx]
push 0FFFFD8F0h
mov dword ptr [ebp + 034h], 0C2C80000h
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 03Ch]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 030h
ret 018h
db 090h
.text ends
end
