.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___freetlocinfo:near
extern __getptd:near
extern unk_8e2ec0:byte
extern unk_8e2f14:byte
public sub_82524d
public loc_825273
public loc_82527c
public loc_825285
public loc_82528e
public loc_825297
public loc_8252b7
public loc_8252c6
public loc_8252d5
public loc_8252e4
public loc_82530a
.text segment byte public use32 'CODE'
sub_82524d:
push esi
call near ptr __getptd
mov esi, eax
mov eax, dword ptr [esi + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je near ptr loc_82530a
test eax, eax
je short loc_825297
mov ecx, dword ptr [eax + 02Ch]
dec dword ptr [eax]
test ecx, ecx
je short loc_825273
dec dword ptr [ecx]
loc_825273:
mov ecx, dword ptr [eax + 034h]
test ecx, ecx
je short loc_82527c
dec dword ptr [ecx]
loc_82527c:
mov ecx, dword ptr [eax + 030h]
test ecx, ecx
je short loc_825285
dec dword ptr [ecx]
loc_825285:
mov ecx, dword ptr [eax + 040h]
test ecx, ecx
je short loc_82528e
dec dword ptr [ecx]
loc_82528e:
mov ecx, dword ptr [eax + 04Ch]
dec dword ptr [ecx + 0B4h]
loc_825297:
mov ecx, dword ptr ds:[unk_8e2f14]
mov dword ptr [esi + 064h], ecx
mov ecx, dword ptr ds:[unk_8e2f14]
inc dword ptr [ecx]
mov ecx, dword ptr ds:[unk_8e2f14]
mov ecx, dword ptr [ecx + 02Ch]
test ecx, ecx
je short loc_8252b7
inc dword ptr [ecx]
loc_8252b7:
mov ecx, dword ptr ds:[unk_8e2f14]
mov ecx, dword ptr [ecx + 034h]
test ecx, ecx
je short loc_8252c6
inc dword ptr [ecx]
loc_8252c6:
mov ecx, dword ptr ds:[unk_8e2f14]
mov ecx, dword ptr [ecx + 030h]
test ecx, ecx
je short loc_8252d5
inc dword ptr [ecx]
loc_8252d5:
mov ecx, dword ptr ds:[unk_8e2f14]
mov ecx, dword ptr [ecx + 040h]
test ecx, ecx
je short loc_8252e4
inc dword ptr [ecx]
loc_8252e4:
mov ecx, dword ptr ds:[unk_8e2f14]
mov ecx, dword ptr [ecx + 04Ch]
inc dword ptr [ecx + 0B4h]
test eax, eax
je short loc_82530a
cmp dword ptr [eax], 0
jne short loc_82530a
cmp eax, offset unk_8e2ec0
je short loc_82530a
push eax
call near ptr ___freetlocinfo
pop ecx
loc_82530a:
mov eax, dword ptr [esi + 064h]
pop esi
ret
.text ends
end
