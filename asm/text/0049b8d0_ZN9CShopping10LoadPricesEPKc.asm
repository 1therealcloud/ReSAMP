.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CShopping11FindSectionEiPKc:near
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CShopping17ms_numItemsInShopE:byte
extern _ZN9CShopping17ms_priceModifiersE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
extern _ZN9CShopping23GetPriceSectionFromNameEPKc:near
extern _ZN9CShopping6GetKeyEPKci:near
extern _strtok:near
extern aDataShopping_d:byte
extern aR:byte
extern atoi:near
extern sectionName:byte
extern strncpy:near
extern unk_85a51c:byte
extern unk_8a61d8:byte
extern unk_a98654:byte
extern unk_a986f0:byte
extern unk_a986f4:byte
extern unk_a986f8:byte
extern unk_a986fc:byte
extern unk_a98700:byte
extern unk_a9a7c8:byte
public _ZN9CShopping10LoadPricesEPKc
public loc_49b915
public loc_49b962
public loc_49b973
public loc_49b99b
public loc_49ba02
public loc_49ba2c
public loc_49ba69
public loc_49baa3
public loc_49babc
public loc_49bac5
public loc_49bad5
public loc_49bb40
public loc_49bb5c
public loc_49bb61
public loc_49bb67
public loc_49bb78
public loc_49bbb0
public loc_49bbb7
public loc_49bbbc
.text segment byte public use32 'CODE'
_ZN9CShopping10LoadPricesEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _ZN9CShopping23GetPriceSectionFromNameEPKc
mov esi, eax
mov eax, dword ptr ds:[unk_a9a7c8]
add esp, 4
cmp esi, eax
db 0Fh,084h,0C9h,02h,00h,00h ; je 0x49bbb7
test eax, eax
je short loc_49b915
mov eax, dword ptr [eax*4 + unk_8a61d8]
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
cmp eax, -1
je short loc_49b915
add eax, 063E7h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_49b915:
push ebp
mov dword ptr ds:[unk_a9a7c8], esi
mov dword ptr ds:[_ZN9CShopping12ms_numPricesE], 0
mov dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE], 0
call near ptr _ZN6CTimer7SuspendEv
push offset aR
push offset aDataShopping_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
push offset sectionName
push ebp
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 010h
test al, al
je short loc_49b962
push edi
push ebp
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 8
loc_49b962:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,084h,05h,02h,00h,00h ; je 0x49bb78
loc_49b973:
mov cl, byte ptr [eax]
cmp cl, 023h
db 0Fh,084h,0E9h,01h,00h,00h ; je 0x49bb67
test cl, cl
db 0Fh,084h,0E1h,01h,00h,00h ; je 0x49bb67
cmp cl, 065h
jne short loc_49b99b
cmp byte ptr [eax + 1], 06Eh
jne short loc_49b99b
cmp byte ptr [eax + 2], 064h
db 0Fh,084h,0DDh,01h,00h,00h ; je 0x49bb78
loc_49b99b:
push offset unk_85a51c
push eax
call near ptr _strtok
mov ecx, dword ptr ds:[unk_a9a7c8]
push ecx
push eax
call near ptr _ZN9CShopping6GetKeyEPKci
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea edx, [ecx + ecx*2]
push offset unk_85a51c
push 0
mov dword ptr [edx*8 + unk_a986f0], eax
call near ptr _strtok
push 8
push eax
mov eax, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea eax, [eax + eax*2]
lea ecx, [eax*8 + unk_a98700]
push ecx
call near ptr strncpy
mov eax, dword ptr ds:[unk_a9a7c8]
add eax, -4
add esp, 024h
cmp eax, 5
db 0Fh,087h,0DAh,00h,00h,00h ; ja 0x49bad5
db 0FFh,024h,085h,0BCh,0BBh,049h,00h ; jmp dword ptr [eax*4 + 0x49bbbc]
loc_49ba02:
push offset unk_85a51c
push 0
call near ptr _strtok
push eax
call near ptr atoi
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea edx, [ecx + ecx*2]
add esp, 0Ch
mov dword ptr [edx*8 + unk_a986f8], eax
jmp near ptr loc_49bad5
loc_49ba2c:
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
mov esi, eax
call near ptr _strtok
push esi
mov edi, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea ecx, [ecx + ecx*2]
push edi
mov dword ptr [ecx*8 + unk_a986f8], eax
call near ptr atoi
add esp, 018h
jmp short loc_49bac5
loc_49ba69:
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
mov esi, eax
call near ptr _strtok
mov edi, eax
mov al, byte ptr [esi]
add esp, 010h
cmp al, 02Dh
jne short loc_49baa3
mov eax, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea eax, [eax + eax*2]
mov dword ptr [eax*8 + unk_a986f8], 0FFFFFFFFh
jmp short loc_49babc
loc_49baa3:
push esi
call near ptr atoi
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea ecx, [ecx + ecx*2]
add esp, 4
mov dword ptr [ecx*8 + unk_a986f8], eax
loc_49babc:
push edi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
loc_49bac5:
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea edx, [ecx + ecx*2]
mov dword ptr [edx*8 + unk_a986fc], eax
loc_49bad5:
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
call near ptr _strtok
push offset unk_85a51c
push 0
call near ptr _strtok
mov ecx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
lea esi, [ecx + ecx*2]
push eax
shl esi, 3
call near ptr atoi
mov ecx, dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE]
mov dword ptr [esi + unk_a986f4], eax
add esp, 02Ch
xor eax, eax
test ecx, ecx
jle short loc_49bb61
jmp short loc_49bb40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_49bb40:
mov edx, dword ptr [esi + unk_a986f0]
cmp edx, dword ptr [eax*8 + _ZN9CShopping17ms_priceModifiersE]
jne short loc_49bb5c
mov edx, dword ptr [eax*8 + unk_a98654]
mov dword ptr [esi + unk_a986f4], edx
loc_49bb5c:
inc eax
cmp eax, ecx
jl short loc_49bb40
loc_49bb61:
inc dword ptr ds:[_ZN9CShopping12ms_numPricesE]
loc_49bb67:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,085h,0FBh,0FDh,0FFh,0FFh ; jne 0x49b973
loc_49bb78:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
mov eax, dword ptr ds:[unk_a9a7c8]
mov eax, dword ptr [eax*4 + unk_8a61d8]
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 8
cmp eax, -1
pop ebp
je short loc_49bbb0
add eax, 063E7h
push 01Ah
push eax
call near ptr _ZN10CStreaming12RequestModelEii
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
loc_49bbb0:
pop edi
pop esi
jmp near ptr _ZN6CTimer6ResumeEv
loc_49bbb7:
pop edi
pop esi
ret
db 08Bh,0FFh
loc_49bbbc:
dd offset loc_49ba2c
db 02Ch,0BAh,049h,00h,069h,0BAh,049h,00h,0D5h,0BAh,049h,00h,0D5h,0BAh,049h,00h
db 02h,0BAh,049h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
