.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rpMaterialListSetSize
public loc_74e2f7
public loc_74e306
public loc_74e337
public loc_74e33c
.text segment byte public use32 'CODE'
__rpMaterialListSetSize:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
cmp dword ptr [esi + 8], ebx
jge short loc_74e33c
mov eax, dword ptr [esi]
lea edi, [ebx*4]
push 01030008h
push edi
test eax, eax
je short loc_74e2f7
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 013Ch]
add esp, 0Ch
jmp short loc_74e306
loc_74e2f7:
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0134h]
add esp, 8
loc_74e306:
test eax, eax
jne short loc_74e337
push edi
push 080000013h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_74e337:
mov dword ptr [esi], eax
mov dword ptr [esi + 8], ebx
loc_74e33c:
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
