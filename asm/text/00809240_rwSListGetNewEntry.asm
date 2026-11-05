.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rwSListGetNewEntry
public loc_8092be
public loc_8092d0
.text segment byte public use32 'CODE'
__rwSListGetNewEntry:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 4]
cmp eax, ecx
jl short loc_8092d0
mov eax, dword ptr [esp + 014h]
push eax
mov eax, ecx
cdq
and edx, 3
add eax, edx
mov edx, dword ptr ds:[_RwEngineInstance]
sar eax, 2
add eax, ecx
mov ecx, dword ptr [esi]
imul eax, dword ptr [esi + 0Ch]
push eax
push ecx
call dword ptr [edx + 013Ch]
mov ecx, dword ptr [esi + 8]
add esp, 0Ch
test eax, eax
jne short loc_8092be
mov eax, ecx
mov dword ptr [esp + 4], 1
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
imul eax, dword ptr [esi + 0Ch]
push eax
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_8092be:
mov dword ptr [esi], eax
mov eax, ecx
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
mov dword ptr [esi + 8], eax
loc_8092d0:
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 0Ch]
imul eax, ecx
mov edx, dword ptr [esi]
add eax, edx
inc ecx
mov dword ptr [esi + 4], ecx
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
