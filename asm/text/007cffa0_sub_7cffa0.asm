.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnableToWriteI:byte
extern aValidPaletteRe:byte
extern sub_7cfe00:near
extern sub_7d3480:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7da940:near
extern sub_7daf10:near
extern sub_7db910:near
extern sub_7dc4f0:near
extern sub_7dc760:near
extern sub_7dc9b0:near
extern sub_7dcc50:near
extern sub_7dcd90:near
extern sub_7dd020:near
extern sub_7dd130:near
extern sub_7dd3a0:near
extern sub_7dd500:near
public sub_7cffa0
public loc_7cffd3
public loc_7cffe7
public loc_7d0004
public loc_7d001f
public loc_7d003d
public loc_7d0056
public loc_7d0070
public loc_7d008f
public loc_7d00d5
public loc_7d00fd
public loc_7d011b
public loc_7d0131
public loc_7d0151
public loc_7d015c
public loc_7d0177
public loc_7d0199
public loc_7d01b1
public loc_7d01bb
public loc_7d01c6
public loc_7d01e5
public loc_7d0215
public loc_7d0227
public loc_7d0240
.text segment byte public use32 'CODE'
sub_7cffa0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push esi
push ebp
call near ptr sub_7cfe00
mov al, byte ptr [esi + 8]
add esp, 8
test al, 8
je short loc_7cffd3
mov ecx, dword ptr [esi + 010h]
xor eax, eax
mov ax, word ptr [esi + 014h]
push eax
push ecx
push ebp
call near ptr sub_7daf10
add esp, 0Ch
jmp short loc_7cffe7
loc_7cffd3:
cmp byte ptr [esi + 019h], 3
jne short loc_7cffe7
push offset aValidPaletteRe
push ebp
call near ptr sub_7d34f0
add esp, 8
loc_7cffe7:
test byte ptr [esi + 8], 010h
je short loc_7d003d
test dword ptr [ebp + 070h], 080000h
je short loc_7d001f
cmp byte ptr [esi + 019h], 3
jne short loc_7d001f
xor eax, eax
cmp word ptr [esi + 016h], ax
jbe short loc_7d001f
loc_7d0004:
mov edx, dword ptr [esi + 04Ch]
mov bl, byte ptr [eax + edx*1]
lea ecx, [eax + edx*1]
or dl, 0FFh
sub dl, bl
inc eax
mov byte ptr [ecx], dl
xor ecx, ecx
mov cx, word ptr [esi + 016h]
cmp eax, ecx
jl short loc_7d0004
loc_7d001f:
xor edx, edx
xor eax, eax
mov dl, byte ptr [esi + 019h]
mov ax, word ptr [esi + 016h]
push edx
mov edx, dword ptr [esi + 04Ch]
lea ecx, [esi + 050h]
push eax
push ecx
push edx
push ebp
call near ptr sub_7dc4f0
add esp, 014h
loc_7d003d:
test byte ptr [esi + 8], 020h
je short loc_7d0056
xor eax, eax
lea ecx, [esi + 05Ah]
mov al, byte ptr [esi + 019h]
push eax
push ecx
push ebp
call near ptr sub_7dc760
add esp, 0Ch
loc_7d0056:
test byte ptr [esi + 8], 040h
je short loc_7d0070
mov eax, dword ptr [esi + 07Ch]
xor edx, edx
mov dx, word ptr [esi + 014h]
push edx
push eax
push ebp
call near ptr sub_7dc9b0
add esp, 0Ch
loc_7d0070:
mov eax, dword ptr [esi + 8]
test ah, 1
je short loc_7d008f
mov edx, dword ptr [esi + 068h]
mov eax, dword ptr [esi + 064h]
xor ecx, ecx
mov cl, byte ptr [esi + 06Ch]
push ecx
push edx
push eax
push ebp
call near ptr sub_7dd020
add esp, 010h
loc_7d008f:
mov eax, dword ptr [esi + 8]
test ah, 4
je short loc_7d00d5
mov ecx, dword ptr [esi + 0B0h]
mov edx, dword ptr [esi + 0ACh]
push ecx
xor eax, eax
mov al, byte ptr [esi + 0B5h]
xor ecx, ecx
mov cl, byte ptr [esi + 0B4h]
push edx
mov edx, dword ptr [esi + 0A8h]
push eax
mov eax, dword ptr [esi + 0A4h]
push ecx
mov ecx, dword ptr [esi + 0A0h]
push edx
push eax
push ecx
push ebp
call near ptr sub_7dd130
add esp, 020h
loc_7d00d5:
mov eax, dword ptr [esi + 8]
test ah, 040h
je short loc_7d00fd
mov edx, dword ptr [esi + 0F4h]
mov eax, dword ptr [esi + 0F0h]
xor ecx, ecx
push edx
mov cl, byte ptr [esi + 0DCh]
push eax
push ecx
push ebp
call near ptr sub_7dd3a0
add esp, 010h
loc_7d00fd:
mov al, byte ptr [esi + 8]
test al, al
jns short loc_7d011b
mov eax, dword ptr [esi + 074h]
mov ecx, dword ptr [esi + 070h]
xor edx, edx
mov dl, byte ptr [esi + 078h]
push edx
push eax
push ecx
push ebp
call near ptr sub_7dd500
add esp, 010h
loc_7d011b:
mov eax, dword ptr [esi + 8]
test ah, 020h
je short loc_7d0151
mov eax, dword ptr [esi + 0D8h]
xor edi, edi
test eax, eax
jle short loc_7d0151
xor ebx, ebx
loc_7d0131:
mov edx, dword ptr [esi + 0D4h]
add edx, ebx
push edx
push ebp
call near ptr sub_7db910
mov eax, dword ptr [esi + 0D8h]
add esp, 8
inc edi
add ebx, 010h
cmp edi, eax
jl short loc_7d0131
loc_7d0151:
mov eax, dword ptr [esi + 030h]
xor ebx, ebx
test eax, eax
jle short loc_7d01c6
xor edi, edi
loc_7d015c:
mov eax, dword ptr [esi + 038h]
add eax, edi
mov ecx, dword ptr [eax]
test ecx, ecx
jle short loc_7d0177
push offset aUnableToWriteI
push ebp
call near ptr sub_7d3510
add esp, 8
jmp short loc_7d01b1
loc_7d0177:
jne short loc_7d0199
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
push ecx
push 0
push edx
push eax
push ebp
call near ptr sub_7dcd90
mov ecx, dword ptr [esi + 038h]
add esp, 014h
mov dword ptr [edi + ecx*1], 0FFFFFFFEh
jmp short loc_7d01bb
loc_7d0199:
cmp ecx, -1
jne short loc_7d01bb
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
push 0
push edx
push eax
push ebp
call near ptr sub_7dcc50
add esp, 010h
loc_7d01b1:
mov ecx, dword ptr [esi + 038h]
mov dword ptr [edi + ecx*1], 0FFFFFFFDh
loc_7d01bb:
mov eax, dword ptr [esi + 030h]
inc ebx
add edi, 010h
cmp ebx, eax
jl short loc_7d015c
loc_7d01c6:
mov eax, dword ptr [esi + 0C0h]
test eax, eax
je short loc_7d0240
mov edi, dword ptr [esi + 0BCh]
lea edx, [eax + eax*4]
lea eax, [edi + edx*4]
cmp edi, eax
jae short loc_7d0240
mov ebx, 010000h
loc_7d01e5:
push edi
push ebp
call near ptr sub_7d3480
add esp, 8
cmp eax, 1
je short loc_7d0227
mov cl, byte ptr [edi + 010h]
test cl, cl
je short loc_7d0227
test cl, 2
je short loc_7d0227
test cl, 4
jne short loc_7d0227
test byte ptr [edi + 3], 020h
jne short loc_7d0215
cmp eax, 3
je short loc_7d0215
test dword ptr [ebp + 06Ch], ebx
je short loc_7d0227
loc_7d0215:
mov ecx, dword ptr [edi + 0Ch]
mov edx, dword ptr [edi + 8]
push ecx
push edx
push edi
push ebp
call near ptr sub_7da940
add esp, 010h
loc_7d0227:
mov eax, dword ptr [esi + 0C0h]
mov ecx, dword ptr [esi + 0BCh]
add edi, 014h
lea eax, [eax + eax*4]
lea edx, [ecx + eax*4]
cmp edi, edx
jb short loc_7d01e5
loc_7d0240:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
