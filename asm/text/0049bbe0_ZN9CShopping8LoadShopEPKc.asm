.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _Z20IsValidModForVehiclejP8CVehicle:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CShopping10LoadPricesEPKc:near
extern _ZN9CShopping11FindSectionEiPKc:near
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping13ms_shopLoadedE:byte
extern _ZN9CShopping15ms_shopContentsE:byte
extern _ZN9CShopping17ms_numItemsInShopE:byte
extern _ZN9CShopping6GetKeyEPKci:near
extern _ZN9CShopping7ms_keysE:byte
extern _strtok:near
extern aBought:byte
extern aDataShopping_d:byte
extern aItem:byte
extern aR:byte
extern aShops:byte
extern aType:byte
extern strcasecmp:near
extern unk_85a510:byte
extern unk_a986f0:byte
extern unk_a9a7c8:byte
public _ZN9CShopping8LoadShopEPKc
public loc_49bc07
public loc_49bc50
public loc_49bc54
public loc_49bc68
public loc_49bc7a
public loc_49bc87
public loc_49bc89
public loc_49bc8e
public loc_49bcbb
public loc_49bcd0
public loc_49bcf8
public loc_49bd30
public loc_49bd49
public loc_49bd99
public loc_49bdab
public loc_49bdbc
.text segment byte public use32 'CODE'
_ZN9CShopping8LoadShopEPKc:
sub esp, 020h
push esi
mov esi, dword ptr [esp + 028h]
push offset _ZN9CShopping13ms_shopLoadedE
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_49bc89
mov edx, offset _ZN9CShopping13ms_shopLoadedE
mov eax, esi
sub edx, esi
loc_49bc07:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_49bc07
push ebp
push edi
call near ptr _ZN6CTimer7SuspendEv
push esi
push offset aBought
mov dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE], 0
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_49bc8e
mov eax, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
test eax, eax
jle short loc_49bc87
mov edi, dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE]
mov edx, offset unk_a986f0
mov esi, eax
push ebx
jmp short loc_49bc50
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49bc50:
mov ecx, dword ptr [edx]
xor eax, eax
loc_49bc54:
cmp dword ptr [eax*4 + _ZN9CShopping7ms_keysE], ecx
je short loc_49bc68
inc eax
cmp eax, 0230h
jl short loc_49bc54
or eax, 0FFFFFFFFh
loc_49bc68:
mov bl, byte ptr [eax + _ZN9CShopping13ms_bHasBoughtE]
test bl, bl
je short loc_49bc7a
mov dword ptr [edi*4 + _ZN9CShopping15ms_shopContentsE], ecx
inc edi
loc_49bc7a:
add edx, 018h
dec esi
jne short loc_49bc50
mov dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE], edi
pop ebx
loc_49bc87:
pop edi
pop ebp
loc_49bc89:
pop esi
add esp, 020h
ret
loc_49bc8e:
push offset aR
push offset aDataShopping_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
push offset aShops
push ebp
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 010h
test al, al
je short loc_49bcbb
push esi
push ebp
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 8
loc_49bcbb:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
je near ptr loc_49bdbc
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_49bcd0:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_49bdab
test cl, cl
je near ptr loc_49bdab
cmp cl, 065h
jne short loc_49bcf8
cmp byte ptr [eax + 1], 06Eh
jne short loc_49bcf8
cmp byte ptr [eax + 2], 064h
je near ptr loc_49bdbc
loc_49bcf8:
push offset unk_85a510
push eax
call near ptr _strtok
add esp, 8
mov edi, eax
mov esi, offset aType
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_49bd49
push offset unk_85a510
push edx
call near ptr _strtok
add esp, 8
lea edx, [esp + 0Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_49bd30:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx], cl
inc edx
test cl, cl
jne short loc_49bd30
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN9CShopping10LoadPricesEPKc
add esp, 4
jmp short loc_49bdab
loc_49bd49:
mov edi, eax
mov esi, offset aItem
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_49bdab
push offset unk_85a510
push edx
call near ptr _strtok
mov ecx, dword ptr ds:[unk_a9a7c8]
push ecx
push eax
call near ptr _ZN9CShopping6GetKeyEPKci
mov esi, eax
mov eax, dword ptr ds:[unk_a9a7c8]
add esp, 010h
cmp eax, 1
jne short loc_49bd99
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push eax
push esi
call near ptr _Z20IsValidModForVehiclejP8CVehicle
add esp, 010h
test al, al
je short loc_49bdab
loc_49bd99:
mov eax, dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE]
mov dword ptr [eax*4 + _ZN9CShopping15ms_shopContentsE], esi
inc eax
mov dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE], eax
loc_49bdab:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_49bcd0
loc_49bdbc:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop ebp
pop esi
add esp, 020h
jmp near ptr _ZN6CTimer6ResumeEv
.text ends
end
