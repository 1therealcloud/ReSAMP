.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _TextureDefaultFind
public loc_7f5405
public loc_7f5419
public loc_7f5429
public loc_7f5436
public loc_7f5443
public loc_7f544b
public loc_7f545f
public loc_7f5469
public loc_7f5473
public loc_7f5481
public loc_7f5497
public loc_7f54aa
public loc_7f54b7
public loc_7f54c4
public loc_7f54cc
public loc_7f54d4
public loc_7f54d8
public loc_7f54dc
public loc_7f54ea
public loc_7f54ec
.text segment byte public use32 'CODE'
_TextureDefaultFind:
sub esp, 8
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
add ecx, eax
push ebx
push ebp
push esi
mov eax, dword ptr [ecx + 010h]
push edi
test eax, eax
mov dword ptr [esp + 014h], ecx
je short loc_7f5469
mov edi, dword ptr [eax + 8]
add eax, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
je near ptr loc_7f54ea
mov ebp, dword ptr [esp + 01Ch]
loc_7f5405:
lea ebx, [edi - 8]
lea eax, [ebx + 010h]
test eax, eax
je short loc_7f544b
mov edx, eax
mov esi, ebp
mov al, byte ptr [edx]
test al, al
je short loc_7f5443
loc_7f5419:
mov cl, byte ptr [esi]
test cl, cl
je short loc_7f5443
cmp al, 061h
jl short loc_7f5429
cmp al, 07Ah
jg short loc_7f5429
add al, 0E0h
loc_7f5429:
cmp cl, 061h
jl short loc_7f5436
cmp cl, 07Ah
jg short loc_7f5436
add cl, 0E0h
loc_7f5436:
db 03Ah,0C1h ; cmp al, cl
jne short loc_7f544b
mov al, byte ptr [edx + 1]
inc edx
inc esi
test al, al
jne short loc_7f5419
loc_7f5443:
mov dl, byte ptr [edx]
mov al, byte ptr [esi]
db 03Ah,0D0h ; cmp dl, al
je short loc_7f545f
loc_7f544b:
mov edi, dword ptr [edi]
mov eax, dword ptr [esp + 010h]
cmp edi, eax
jne short loc_7f5405
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7f545f:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 8
ret
loc_7f5469:
mov eax, dword ptr [ecx]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
je short loc_7f54ea
loc_7f5473:
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [eax - 8]
lea ebp, [eax - 8]
cmp ebx, ebp
je short loc_7f54dc
loc_7f5481:
lea eax, [ebx - 8]
lea ecx, [eax + 010h]
test ecx, ecx
je short loc_7f54cc
mov edi, dword ptr [esp + 01Ch]
mov esi, ecx
mov cl, byte ptr [esi]
test cl, cl
je short loc_7f54c4
loc_7f5497:
mov dl, byte ptr [edi]
test dl, dl
je short loc_7f54c4
cmp cl, 061h
jl short loc_7f54aa
cmp cl, 07Ah
jg short loc_7f54aa
add cl, 0E0h
loc_7f54aa:
cmp dl, 061h
jl short loc_7f54b7
cmp dl, 07Ah
jg short loc_7f54b7
add dl, 0E0h
loc_7f54b7:
db 03Ah,0CAh ; cmp cl, dl
jne short loc_7f54cc
mov cl, byte ptr [esi + 1]
inc esi
inc edi
test cl, cl
jne short loc_7f5497
loc_7f54c4:
mov cl, byte ptr [esi]
mov dl, byte ptr [edi]
db 03Ah,0CAh ; cmp cl, dl
je short loc_7f54d4
loc_7f54cc:
mov ebx, dword ptr [ebx]
cmp ebx, ebp
jne short loc_7f5481
jmp short loc_7f54d8
loc_7f54d4:
test eax, eax
jne short loc_7f54ec
loc_7f54d8:
mov ecx, dword ptr [esp + 014h]
loc_7f54dc:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jne short loc_7f5473
loc_7f54ea:
xor eax, eax
loc_7f54ec:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
