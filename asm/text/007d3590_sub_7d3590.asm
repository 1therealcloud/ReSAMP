.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_883234:byte
public sub_7d3590
public loc_7d359f
public loc_7d35bd
public loc_7d35c2
public loc_7d35eb
public loc_7d3601
.text segment byte public use32 'CODE'
sub_7d3590:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor eax, eax
xor esi, esi
loc_7d359f:
xor ecx, ecx
mov cl, byte ptr [esi + ebp*1 + 011Ch]
inc esi
cmp ecx, 029h
jl short loc_7d35c2
cmp ecx, 07Ah
jg short loc_7d35c2
cmp ecx, 05Ah
jle short loc_7d35bd
cmp ecx, 061h
jl short loc_7d35c2
loc_7d35bd:
mov byte ptr [eax + edi*1], cl
jmp short loc_7d35eb
loc_7d35c2:
mov edx, ecx
mov byte ptr [eax + edi*1], 05Bh
sar edx, 4
and edx, 0Fh
inc eax
and ecx, 0Fh
inc eax
mov dl, byte ptr [edx + unk_883234]
mov byte ptr [eax + edi*1 - 1], dl
mov cl, byte ptr [ecx + unk_883234]
mov byte ptr [eax + edi*1], cl
inc eax
mov byte ptr [eax + edi*1], 05Dh
loc_7d35eb:
inc eax
cmp esi, 4
jl short loc_7d359f
mov esi, dword ptr [esp + 018h]
test esi, esi
jne short loc_7d3601
mov byte ptr [eax + edi*1], 0
pop edi
pop esi
pop ebp
ret
loc_7d3601:
mov byte ptr [eax + edi*1], 03Ah
inc eax
mov ecx, 010h
mov byte ptr [eax + edi*1], 020h
lea eax, [eax + edi*1 + 1]
mov edi, eax
rep movsd
pop edi
pop esi
mov byte ptr [eax + 03Fh], 0
pop ebp
ret
db 090h
.text ends
end
