.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _Z8_rwerroriz:near
extern aNull_1:byte
extern a_dds:byte
extern sub_802f60:near
extern sub_80e9b0:near
extern sub_81f360:near
public _sub_820A10
public loc_820a4b
public loc_820a7f
public loc_820a8f
public loc_820aec
public loc_820b12
public loc_820b1f
public loc_820b7e
public loc_820b99
public loc_820bad
public loc_820bb7
public loc_820c66
.text segment byte public use32 'CODE'
_sub_820A10:
sub esp, 0108h
push ebx
push ebp
push esi
push edi
call near ptr sub_802f60
mov ebp, dword ptr [esp + 011Ch]
mov esi, eax
push ebp
call near ptr sub_80e9b0
add esp, 4
cmp eax, 1
je near ptr loc_820b99
test esi, esi
je near ptr loc_820b99
cmp byte ptr [esi], 0
je near ptr loc_820b99
loc_820a4b:
cmp byte ptr [esi], 0
je near ptr loc_820aec
mov eax, dword ptr ds:[_RwEngineInstance]
push 03Bh
push esi
call dword ptr [eax + 010Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 03Bh
push esi
call dword ptr [ecx + 010Ch]
mov ebx, eax
add esp, 010h
test ebx, ebx
je short loc_820a7f
sub eax, esi
inc ebx
jmp short loc_820a8f
loc_820a7f:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0120h]
add esp, 4
loc_820a8f:
mov ecx, eax
lea edi, [esp + 018h]
mov edx, ecx
lea eax, [esp + eax*1 + 018h]
shr ecx, 2
rep movsd
mov ecx, edx
push ebp
and ecx, 3
push eax
rep movsb
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0F8h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 020h]
push offset a_dds
push edx
call dword ptr [eax + 0100h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 028h]
push ecx
call dword ptr [edx + 0C4h]
add esp, 014h
test eax, eax
jne short loc_820b1f
test ebx, ebx
mov esi, ebx
jne near ptr loc_820a4b
loc_820aec:
push offset aNull_1
push ebp
push 016h
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
loc_820b12:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0108h
ret
loc_820b1f:
lea eax, [esp + 018h]
push eax
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_820b12
push esi
call near ptr sub_81f360
push 0
push esi
mov edi, eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 0Ch
test edi, edi
je short loc_820b12
push edi
call near ptr _Z15RwTextureCreateP8RwRaster
mov esi, eax
add esp, 4
test esi, esi
je short loc_820b12
mov al, byte ptr [edi + 023h]
test al, al
jns short loc_820b7e
push ebp
push esi
mov byte ptr [esi + 050h], 6
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_820b7e:
push ebp
push esi
mov byte ptr [esi + 050h], 2
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_820b99:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0120h]
mov edi, eax
add esp, 4
add edi, ebp
loc_820bad:
dec edi
cmp edi, ebp
jb short loc_820bb7
cmp byte ptr [edi], 05Ch
jne short loc_820bad
loc_820bb7:
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 018h]
push ebp
push edx
call dword ptr [eax + 0F8h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 020h]
push offset a_dds
push ecx
call dword ptr [edx + 0100h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 028h]
push eax
call dword ptr [ecx + 0C4h]
add esp, 014h
test eax, eax
je near ptr loc_820aec
lea edx, [esp + 018h]
push edx
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_820b12
push esi
call near ptr sub_81f360
push 0
push esi
mov ebx, eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 0Ch
test ebx, ebx
je near ptr loc_820b12
push ebx
call near ptr _Z15RwTextureCreateP8RwRaster
mov esi, eax
add esp, 4
test esi, esi
je near ptr loc_820b12
mov al, byte ptr [ebx + 023h]
test al, al
jns short loc_820c66
inc edi
mov byte ptr [esi + 050h], 6
push edi
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_820c66:
inc edi
mov byte ptr [esi + 050h], 2
push edi
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
