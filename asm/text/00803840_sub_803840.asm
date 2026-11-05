.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public sub_803840
public loc_80388d
public loc_803891
public loc_803899
public loc_8038b2
public loc_8038bf
public loc_8038cc
public loc_8038d4
public loc_803910
public loc_803922
.text segment byte public use32 'CODE'
sub_803840:
sub esp, 8
mov ecx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov edx, dword ptr [ecx + 014h]
push esi
mov eax, dword ptr [ebx + 4]
mov esi, dword ptr [ecx + 018h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 0Ch]
mov ebp, dword ptr [ebx + 014h]
push edi
mov edi, dword ptr [ebx + 8]
shl eax, 8
or eax, dword ptr [ebx + 0Ch]
cmp eax, 0808h
ja near ptr loc_803910
je short loc_8038bf
sub eax, 0404h
je short loc_8038bf
sub eax, 4
je short loc_8038cc
sub eax, 018h
jne near ptr loc_803922
loc_80388d:
test edi, edi
jle short loc_8038bf
loc_803891:
xor eax, eax
cmp dword ptr [esp + 01Ch], eax
jle short loc_8038b2
loc_803899:
xor ecx, ecx
mov cl, byte ptr [eax + edx*1]
inc eax
mov ecx, dword ptr [esi + ecx*4]
mov dword ptr [ebp + eax*4 - 4], ecx
mov ecx, dword ptr [esp + 01Ch]
cmp eax, ecx
jl short loc_803899
mov ecx, dword ptr [esp + 020h]
loc_8038b2:
mov eax, dword ptr [ecx + 010h]
add edx, eax
mov eax, dword ptr [ebx + 010h]
add ebp, eax
dec edi
jne short loc_803891
loc_8038bf:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_8038cc:
test edi, edi
jle short loc_8038bf
mov dword ptr [esp + 010h], edi
loc_8038d4:
mov ecx, dword ptr [esp + 01Ch]
mov esi, edx
mov eax, ecx
mov edi, ebp
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 010h]
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [ecx + 010h]
mov ecx, dword ptr [ebx + 010h]
add edx, esi
add ebp, ecx
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_8038d4
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_803910:
cmp eax, 0820h
je near ptr loc_80388d
cmp eax, 02020h
je short loc_8038bf
loc_803922:
push 080000009h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h
.text ends
end
