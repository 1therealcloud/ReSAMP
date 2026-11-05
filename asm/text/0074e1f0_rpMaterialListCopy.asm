.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rpMaterialListCopy
public loc_74e26a
public loc_74e273
public loc_74e28e
public loc_74e293
public loc_74e2a5
.text segment byte public use32 'CODE'
__rpMaterialListCopy:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 4]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi], 0
cmp dword ptr [edi], 0
je near ptr loc_74e2a5
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, ecx
shl eax, 2
push 01030008h
push eax
call dword ptr [edx + 0134h]
add esp, 8
mov dword ptr [esi], eax
test eax, eax
jne short loc_74e26a
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 8], 2
shl esi, 2
push esi
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 014h], eax
lea eax, [esp + 010h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_74e26a:
mov ecx, dword ptr [esi + 4]
xor eax, eax
test ecx, ecx
jle short loc_74e28e
loc_74e273:
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [edx + eax*4], ecx
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + eax*4]
inc word ptr [ecx + 018h]
mov ecx, dword ptr [esi + 4]
inc eax
cmp eax, ecx
jl short loc_74e273
loc_74e28e:
cmp eax, dword ptr [esi + 8]
jge short loc_74e2a5
loc_74e293:
mov ecx, dword ptr [esi]
inc eax
mov dword ptr [ecx + eax*4 - 4], 0
mov ecx, dword ptr [esi + 8]
cmp eax, ecx
jl short loc_74e293
loc_74e2a5:
mov eax, esi
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h
.text ends
end
