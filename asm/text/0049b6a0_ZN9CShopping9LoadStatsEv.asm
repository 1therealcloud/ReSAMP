.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN11CWeaponInfo14FindWeaponTypeEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CShopping11FindSectionEiPKc:near
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping18ms_numBuyableItemsE:byte
extern _ZN9CShopping7ms_keysE:byte
extern _strtok:near
extern aDataShopping_d:byte
extern aR:byte
extern atoi:near
extern sectionName:byte
extern strcasecmp:near
extern sub_49abd0:near
extern sub_49af10:near
extern unk_85a51c:byte
extern unk_8a61d8:byte
extern unk_a974d0:byte
extern unk_a974d1:byte
extern unk_a974d2:byte
extern unk_a974d3:byte
public _ZN9CShopping9LoadStatsEv
public loc_49b6e4
public loc_49b6e6
public loc_49b70d
public loc_49b720
public loc_49b748
public loc_49b772
public loc_49b778
public loc_49b795
public loc_49b79b
public loc_49b7a2
public loc_49b7e8
public loc_49b803
public loc_49b895
public loc_49b8a6
public loc_49b8bb
.text segment byte public use32 'CODE'
_ZN9CShopping9LoadStatsEv:
sub esp, 010h
push ebx
push edi
push offset aR
push offset aDataShopping_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
push offset sectionName
push ebx
mov dword ptr [esp + 024h], ebx
call near ptr _ZN9CShopping11FindSectionEiPKc
push ebx
mov dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE], 0
call near ptr sub_49af10
mov edi, eax
add esp, 014h
test edi, edi
je near ptr loc_49b8bb
push ebp
push esi
loc_49b6e4:
xor esi, esi
loc_49b6e6:
mov eax, dword ptr [esi*4 + unk_8a61d8]
push eax
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_49b772
inc esi
cmp esi, 0Bh
jl short loc_49b6e6
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov esi, dword ptr [esp + 014h]
loc_49b70d:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
je near ptr loc_49b8a6
mov edi, edi
loc_49b720:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_49b895
test cl, cl
je near ptr loc_49b895
cmp cl, 065h
jne short loc_49b748
cmp byte ptr [eax + 1], 06Eh
jne short loc_49b748
cmp byte ptr [eax + 2], 064h
je near ptr loc_49b8a6
loc_49b748:
push offset unk_85a51c
push eax
call near ptr _strtok
add esp, 8
cmp esi, 4
je short loc_49b795
cmp esi, 6
je short loc_49b795
cmp esi, 5
je short loc_49b795
cmp esi, 9
jne short loc_49b778
push eax
call near ptr _ZN11CWeaponInfo14FindWeaponTypeEPKc
jmp short loc_49b79b
loc_49b772:
mov dword ptr [esp + 014h], esi
jmp short loc_49b70d
loc_49b778:
cmp esi, 2
je short loc_49b7a2
lea ecx, [esp + 010h]
push ecx
push eax
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
jmp short loc_49b7a2
loc_49b795:
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
loc_49b79b:
add esp, 4
mov dword ptr [esp + 010h], eax
loc_49b7a2:
mov eax, dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE]
mov edx, dword ptr [esp + 010h]
push offset unk_85a51c
push 0
mov dword ptr [eax*4 + _ZN9CShopping7ms_keysE], edx
mov byte ptr [eax + _ZN9CShopping13ms_bHasBoughtE], 0
call near ptr _strtok
add esp, 8
cmp esi, 4
jl short loc_49b803
cmp esi, 6
jle short loc_49b7e8
cmp esi, 9
jne short loc_49b803
push offset unk_85a51c
push 0
call near ptr _strtok
add esp, 8
jmp short loc_49b803
loc_49b7e8:
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
call near ptr _strtok
add esp, 010h
loc_49b803:
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
mov esi, eax
call near ptr _strtok
push offset unk_85a51c
push 0
mov edi, eax
call near ptr _strtok
push offset unk_85a51c
push 0
mov ebp, eax
call near ptr _strtok
push esi
mov ebx, eax
call near ptr sub_49abd0
mov esi, dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE]
push ebp
mov byte ptr [esi*4 + unk_a974d0], al
call near ptr sub_49abd0
push edi
mov byte ptr [esi*4 + unk_a974d2], al
call near ptr atoi
push ebx
mov dword ptr [esp + 048h], eax
call near ptr atoi
mov ecx, dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE]
mov dl, byte ptr [esp + 048h]
mov ebx, dword ptr [esp + 04Ch]
mov esi, dword ptr [esp + 044h]
mov byte ptr [ecx*4 + unk_a974d1], dl
add esp, 030h
mov byte ptr [ecx*4 + unk_a974d3], al
inc ecx
mov dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE], ecx
loc_49b895:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_49b720
loc_49b8a6:
push ebx
call near ptr sub_49af10
mov edi, eax
add esp, 4
test edi, edi
jne near ptr loc_49b6e4
pop esi
pop ebp
loc_49b8bb:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
