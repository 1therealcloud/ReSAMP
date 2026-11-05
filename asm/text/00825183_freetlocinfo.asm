.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___free_lconv_mon:near
extern ___free_lconv_num:near
extern __free_lc_time:near
extern _free:near
extern unk_c9aefc:byte
extern unk_c9af00:byte
extern unk_c9c2c4:byte
extern unk_c9c2c8:byte
extern unk_c9c2d0:byte
public ___freetlocinfo
public loc_8251c4
public loc_8251e7
public loc_8251f9
public loc_82521c
public loc_825243
.text segment byte public use32 'CODE'
___freetlocinfo:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 03Ch]
push edi
xor edi, edi
cmp eax, dword ptr ds:[unk_c9af00]
je short loc_8251f9
cmp eax, edi
je short loc_8251f9
mov eax, dword ptr [esi + 02Ch]
cmp dword ptr [eax], edi
jne short loc_8251f9
mov eax, dword ptr [esi + 034h]
cmp eax, edi
je short loc_8251c4
cmp dword ptr [eax], edi
jne short loc_8251c4
cmp eax, dword ptr ds:[unk_c9c2c8]
je short loc_8251c4
push eax
call near ptr _free
push dword ptr [esi + 03Ch]
call near ptr ___free_lconv_mon
pop ecx
pop ecx
loc_8251c4:
mov eax, dword ptr [esi + 030h]
cmp eax, edi
je short loc_8251e7
cmp dword ptr [eax], edi
jne short loc_8251e7
cmp eax, dword ptr ds:[unk_c9c2d0]
je short loc_8251e7
push eax
call near ptr _free
push dword ptr [esi + 03Ch]
call near ptr ___free_lconv_num
pop ecx
pop ecx
loc_8251e7:
push dword ptr [esi + 02Ch]
call near ptr _free
push dword ptr [esi + 03Ch]
call near ptr _free
pop ecx
pop ecx
loc_8251f9:
mov eax, dword ptr [esi + 040h]
cmp eax, dword ptr ds:[unk_c9c2c4]
je short loc_82521c
cmp eax, edi
je short loc_82521c
cmp dword ptr [eax], edi
jne short loc_82521c
push eax
call near ptr _free
push dword ptr [esi + 044h]
call near ptr _free
pop ecx
pop ecx
loc_82521c:
mov eax, dword ptr [esi + 050h]
cmp eax, dword ptr ds:[unk_c9aefc]
je short loc_825243
cmp eax, edi
je short loc_825243
cmp dword ptr [eax + 0B4h], edi
jne short loc_825243
push eax
call near ptr __free_lc_time
push dword ptr [esi + 050h]
call near ptr _free
pop ecx
pop ecx
loc_825243:
push esi
call near ptr _free
pop ecx
pop edi
pop esi
ret
.text ends
end
