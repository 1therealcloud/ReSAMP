.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b72f78:byte
extern unk_b72f98:byte
extern unk_b72fba:byte
extern unk_b72ffa:byte
extern unk_b7313c:byte
extern unk_b73146:byte
extern unk_b73148:byte
extern unk_b73174:byte
extern unk_b7317a:byte
extern unk_b731e8:byte
extern unk_b73208:byte
extern unk_b7322a:byte
extern unk_b7326a:byte
extern unk_b733ac:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733e4:byte
extern unk_b733ea:byte
public _sub_541340
public loc_541350
public loc_541360
public loc_541389
public loc_5413b2
public loc_5413c0
public loc_5413ea
public loc_541412
public loc_541427
public loc_54143b
public loc_541444
public loc_541458
public loc_54146c
public loc_541480
public loc_541484
.text segment byte public use32 'CODE'
_sub_541340:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
lea edx, [ecx + 1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_541350:
mov al, byte ptr [ecx]
inc ecx
test al, al
jne short loc_541350
push edi
mov edi, dword ptr [esp + 010h]
sub ecx, edx
xor edx, edx
loc_541360:
cmp word ptr [edx*2 + unk_b7322a], 0
je short loc_541389
cmp word ptr [edx*2 + unk_b72fba], 0
jne short loc_541389
lea eax, [edi - 1]
cmp ecx, eax
jge short loc_541389
mov al, dl
add al, 041h
mov byte ptr [ecx + esi*1], al
inc ecx
mov byte ptr [ecx + esi*1], 0
loc_541389:
cmp word ptr [edx*2 + unk_b7326a], 0
je short loc_5413b2
cmp word ptr [edx*2 + unk_b72ffa], 0
jne short loc_5413b2
lea eax, [edi - 1]
cmp ecx, eax
jge short loc_5413b2
mov al, dl
add al, 061h
mov byte ptr [ecx + esi*1], al
inc ecx
mov byte ptr [ecx + esi*1], 0
loc_5413b2:
inc edx
cmp edx, 01Ah
jl short loc_541360
xor eax, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5413c0:
cmp word ptr [eax*2 + unk_b73208], 0
je short loc_5413ea
cmp word ptr [eax*2 + unk_b72f98], 0
jne short loc_5413ea
lea edx, [edi - 1]
cmp ecx, edx
jge short loc_5413ea
mov dl, al
add dl, 030h
mov byte ptr [ecx + esi*1], dl
inc ecx
mov byte ptr [ecx + esi*1], 0
loc_5413ea:
inc eax
cmp eax, 0Ah
jl short loc_5413c0
cmp word ptr ds:[unk_b731e8], 0
je short loc_541412
cmp word ptr ds:[unk_b72f78], 0
jne short loc_541412
dec edi
cmp ecx, edi
jge short loc_541412
mov byte ptr [ecx + esi*1], 020h
inc ecx
mov byte ptr [ecx + esi*1], 0
loc_541412:
cmp word ptr ds:[unk_b733ac], 0
pop edi
je short loc_541427
cmp word ptr ds:[unk_b7313c], 0
je short loc_54143b
loc_541427:
cmp word ptr ds:[unk_b733e4], 0
je short loc_541444
cmp word ptr ds:[unk_b73174], 0
jne short loc_541444
loc_54143b:
test ecx, ecx
jle short loc_541444
mov byte ptr [ecx + esi*1 - 1], 0
loc_541444:
cmp word ptr ds:[unk_b733ea], 0
je short loc_541458
cmp word ptr ds:[unk_b7317a], 0
je short loc_541480
loc_541458:
cmp word ptr ds:[unk_b733b6], 0
je short loc_54146c
cmp word ptr ds:[unk_b73146], 0
je short loc_541480
loc_54146c:
cmp word ptr ds:[unk_b733b8], 0
je short loc_541484
cmp word ptr ds:[unk_b73148], 0
jne short loc_541484
loc_541480:
xor eax, eax
pop esi
ret
loc_541484:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
