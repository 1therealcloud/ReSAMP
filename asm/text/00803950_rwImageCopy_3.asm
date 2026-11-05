.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public rwImageCopy?3
public loc_803998
public loc_8039c8
public loc_8039cc
public loc_803a03
public loc_803a48
public loc_803a5b
public loc_803a61
public loc_803a7a
public loc_803a91
public loc_803a9e
public loc_803aa2
public loc_803ad1
public loc_803ae5
public loc_803b0a
.text segment byte public use32 'CODE'
rwImageCopy?3:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
push esi
mov ecx, dword ptr [ebx + 0Ch]
push edi
mov edi, dword ptr [eax + 0Ch]
cmp edi, ecx
jne near ptr loc_803a03
mov edi, dword ptr [eax + 018h]
test edi, edi
je short loc_803998
mov esi, dword ptr [ebx + 018h]
test esi, esi
je short loc_803998
cmp ecx, 8
jg short loc_803998
mov edx, 1
shl edx, cl
shl edx, 2
mov ecx, edx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_803998:
mov ecx, dword ptr [eax + 0Ch]
mov edi, dword ptr [eax + 8]
add ecx, 7
mov esi, dword ptr [ebx + 014h]
sar ecx, 3
imul ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 010h], ecx
test edi, edi
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 020h], 0
jle near ptr loc_803b0a
jmp short loc_8039cc
loc_8039c8:
mov ecx, dword ptr [esp + 010h]
loc_8039cc:
mov ebp, ecx
mov edi, edx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov esi, dword ptr [eax + 010h]
mov ecx, dword ptr [ebx + 010h]
mov edi, dword ptr [eax + 8]
add edx, esi
mov esi, dword ptr [esp + 024h]
add esi, ecx
mov ecx, dword ptr [esp + 020h]
inc ecx
mov dword ptr [esp + 024h], esi
cmp ecx, edi
mov dword ptr [esp + 020h], ecx
jl short loc_8039c8
jmp near ptr loc_803b0a
loc_803a03:
mov edx, dword ptr [ebx + 018h]
mov esi, dword ptr [eax + 4]
mov ebp, dword ptr [ebx + 014h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 010h], esi
shl ecx, 8
or ecx, edi
cmp ecx, 0808h
ja near ptr loc_803ad1
je near ptr loc_803b0a
sub ecx, 0404h
je near ptr loc_803b0a
sub ecx, 4
je short loc_803a91
sub ecx, 018h
jne near ptr loc_803ae5
loc_803a48:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jle near ptr loc_803b0a
mov edi, dword ptr [esp + 014h]
mov dword ptr [esp + 020h], ecx
loc_803a5b:
xor ecx, ecx
test esi, esi
jle short loc_803a7a
loc_803a61:
xor ebx, ebx
mov bl, byte ptr [ecx + ebp*1]
inc ecx
mov esi, dword ptr [edi + ebx*4]
mov dword ptr [edx + ecx*4 - 4], esi
mov esi, dword ptr [esp + 010h]
cmp ecx, esi
jl short loc_803a61
mov ebx, dword ptr [esp + 024h]
loc_803a7a:
mov ecx, dword ptr [ebx + 010h]
add ebp, ecx
mov ecx, dword ptr [eax + 010h]
add edx, ecx
mov ecx, dword ptr [esp + 020h]
dec ecx
mov dword ptr [esp + 020h], ecx
jne short loc_803a5b
jmp short loc_803b0a
loc_803a91:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jle short loc_803b0a
mov dword ptr [esp + 020h], ecx
jmp short loc_803aa2
loc_803a9e:
mov esi, dword ptr [esp + 010h]
loc_803aa2:
mov ecx, esi
mov esi, ebp
mov ebx, ecx
mov edi, edx
shr ecx, 2
rep movsd
mov ecx, ebx
mov ebx, dword ptr [esp + 024h]
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 010h]
mov esi, dword ptr [eax + 010h]
mov ecx, dword ptr [esp + 020h]
add ebp, edi
add edx, esi
dec ecx
mov dword ptr [esp + 020h], ecx
jne short loc_803a9e
jmp short loc_803b0a
loc_803ad1:
cmp ecx, 0820h
je near ptr loc_803a48
cmp ecx, 02020h
je short loc_803b0a
loc_803ae5:
push 080000009h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
loc_803b0a:
mov ebp, dword ptr [eax]
pop edi
and ebp, 0FFFFFFFDh
pop esi
mov dword ptr [eax], ebp
mov edx, dword ptr [ebx]
mov ecx, ebp
and edx, 2
or edx, ecx
pop ebp
mov dword ptr [eax], edx
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
