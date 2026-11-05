.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
extern unk_8e3798:byte
extern unk_8e379c:byte
extern unk_8e37a0:byte
extern unk_8e37a4:byte
extern unk_8e37a8:byte
extern unk_8e37ac:byte
extern unk_8e37b0:byte
extern unk_8e37bc:byte
public ___free_lconv_mon
public loc_830092
public loc_8300af
public loc_8300cc
public loc_8300e9
public loc_830106
public loc_830123
public loc_83013f
.text segment byte public use32 'CODE'
___free_lconv_mon:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je near ptr loc_83013f
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 0Ch]
je short loc_830092
cmp eax, dword ptr ds:[unk_8e3798]
je short loc_830092
push eax
call near ptr _free
pop ecx
loc_830092:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 010h]
je short loc_8300af
cmp eax, dword ptr ds:[unk_8e379c]
je short loc_8300af
push eax
call near ptr _free
pop ecx
loc_8300af:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 014h]
je short loc_8300cc
cmp eax, dword ptr ds:[unk_8e37a0]
je short loc_8300cc
push eax
call near ptr _free
pop ecx
loc_8300cc:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 018h]
je short loc_8300e9
cmp eax, dword ptr ds:[unk_8e37a4]
je short loc_8300e9
push eax
call near ptr _free
pop ecx
loc_8300e9:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 01Ch]
je short loc_830106
cmp eax, dword ptr ds:[unk_8e37a8]
je short loc_830106
push eax
call near ptr _free
pop ecx
loc_830106:
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 020h]
je short loc_830123
cmp eax, dword ptr ds:[unk_8e37ac]
je short loc_830123
push eax
call near ptr _free
pop ecx
loc_830123:
mov esi, dword ptr [esi + 024h]
mov eax, dword ptr ds:[unk_8e37bc]
cmp esi, dword ptr [eax + 024h]
je short loc_83013f
cmp esi, dword ptr ds:[unk_8e37b0]
je short loc_83013f
push esi
call near ptr _free
pop ecx
loc_83013f:
pop esi
ret
.text ends
end
