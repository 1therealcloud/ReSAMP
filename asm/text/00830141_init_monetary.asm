.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___free_lconv_mon:near
extern _calloc:near
extern _free:near
extern _malloc:near
extern sub_835996:near
extern unk_8e378c:byte
extern unk_8e37bc:byte
extern unk_c9af00:byte
extern unk_c9af34:byte
extern unk_c9af38:byte
extern unk_c9af60:byte
extern unk_c9c2c8:byte
extern unk_c9c2cc:byte
public ___init_monetary
public loc_83017b
public loc_8301a7
public loc_8301ad
public loc_8301db
public loc_8302f9
public loc_8302fe
public loc_830303
public loc_830314
public loc_830315
public loc_83031c
public loc_830323
public loc_830333
public loc_830346
public loc_830379
public loc_83037b
.text segment byte public use32 'CODE'
___init_monetary:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
xor esi, esi
cmp dword ptr ds:[unk_c9af34], esi
push edi
jne short loc_83017b
cmp dword ptr ds:[unk_c9af38], esi
jne short loc_83017b
mov dword ptr ds:[unk_c9c2c8], esi
mov dword ptr ds:[unk_c9c2cc], esi
mov dword ptr ds:[unk_8e37bc], offset unk_8e378c
mov dword ptr ds:[unk_c9af00], esi
jmp near ptr loc_830379
loc_83017b:
push 030h
push 1
call near ptr _calloc
mov ebx, eax
cmp ebx, esi
pop ecx
pop ecx
je near ptr loc_8302f9
push 4
call near ptr _malloc
mov edi, eax
cmp edi, esi
pop ecx
mov dword ptr [ebp - 4], edi
jne short loc_8301ad
push ebx
call near ptr _free
loc_8301a7:
pop ecx
jmp near ptr loc_8302f9
loc_8301ad:
mov dword ptr [edi], esi
cmp dword ptr ds:[unk_c9af34], esi
je near ptr loc_830333
push 4
call near ptr _malloc
cmp eax, esi
pop ecx
mov dword ptr ds:[unk_c9c2c8], eax
jne short loc_8301db
push ebx
call near ptr _free
push edi
call near ptr _free
pop ecx
jmp short loc_8301a7
loc_8301db:
mov dword ptr [eax], esi
movzx esi, word ptr ds:[unk_c9af60]
lea eax, [ebx + 0Ch]
push eax
push 015h
push esi
push 1
call near ptr sub_835996
mov edi, eax
lea eax, [ebx + 010h]
push eax
push 014h
push esi
push 1
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 014h]
push eax
push 016h
push esi
push 1
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 018h]
push eax
push 017h
push esi
push 1
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [ebx + 01Ch]
push eax
push 018h
push esi
push 1
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 020h]
push eax
push 050h
push esi
push 1
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 024h]
push eax
push 051h
push esi
push 1
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 028h]
push eax
push 01Ah
push esi
push 0
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [ebx + 029h]
push eax
push 019h
push esi
push 0
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 02Ah]
push eax
push 054h
push esi
push 0
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 02Bh]
push eax
push 055h
push esi
push 0
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 02Ch]
push eax
push 056h
push esi
push 0
call near ptr sub_835996
add esp, 040h
or edi, eax
lea eax, [ebx + 02Dh]
push eax
push 057h
push esi
push 0
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 02Eh]
push eax
push 052h
push esi
push 0
call near ptr sub_835996
or edi, eax
lea eax, [ebx + 02Fh]
push eax
push 053h
push esi
push 0
call near ptr sub_835996
add esp, 030h
or eax, edi
je short loc_8302fe
push ebx
call near ptr ___free_lconv_mon
push ebx
call near ptr _free
push dword ptr [ebp - 4]
call near ptr _free
add esp, 0Ch
loc_8302f9:
xor eax, eax
inc eax
jmp short loc_83037b
loc_8302fe:
mov eax, dword ptr [ebx + 01Ch]
jmp short loc_830315
loc_830303:
mov cl, byte ptr [eax]
cmp cl, 030h
jl short loc_83031c
cmp cl, 039h
jg short loc_83031c
sub cl, 030h
mov byte ptr [eax], cl
loc_830314:
inc eax
loc_830315:
cmp byte ptr [eax], 0
jne short loc_830303
jmp short loc_830346
loc_83031c:
cmp cl, 03Bh
jne short loc_830314
mov esi, eax
loc_830323:
lea edi, [esi + 1]
mov cl, byte ptr [edi]
mov byte ptr [esi], cl
mov esi, edi
cmp byte ptr [esi], 0
jne short loc_830323
jmp short loc_830315
loc_830333:
push 0Ch
pop ecx
mov esi, offset unk_8e378c
mov edi, ebx
rep movsd
and dword ptr ds:[unk_c9c2c8], 0
loc_830346:
mov eax, dword ptr ds:[unk_8e37bc]
mov eax, dword ptr [eax]
mov dword ptr [ebx], eax
mov eax, dword ptr ds:[unk_8e37bc]
mov eax, dword ptr [eax + 4]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr ds:[unk_8e37bc]
mov eax, dword ptr [eax + 8]
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [ebp - 4]
mov dword ptr ds:[unk_8e37bc], ebx
mov dword ptr ds:[unk_c9c2cc], eax
mov dword ptr ds:[unk_c9af00], ebx
loc_830379:
xor eax, eax
loc_83037b:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
