.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public sub_8092f0
public loc_80937e
public loc_809392
.text segment byte public use32 'CODE'
sub_8092f0:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
add eax, edi
cmp eax, ecx
jl near ptr loc_809392
mov edx, dword ptr [esp + 01Ch]
mov eax, ecx
push edx
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
add eax, edi
imul eax, dword ptr [esi + 0Ch]
push eax
mov eax, dword ptr [esi]
push eax
call dword ptr [ecx + 013Ch]
mov ecx, dword ptr [esi + 8]
add esp, 0Ch
test eax, eax
jne short loc_80937e
mov eax, ecx
mov dword ptr [esp + 8], 1
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
add eax, edi
imul eax, dword ptr [esi + 0Ch]
push eax
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_80937e:
mov dword ptr [esi], eax
mov eax, ecx
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
add eax, edi
mov dword ptr [esi + 8], eax
loc_809392:
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 0Ch]
imul eax, ecx
mov edx, dword ptr [esi]
add eax, edx
add ecx, edi
mov dword ptr [esi + 4], ecx
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
