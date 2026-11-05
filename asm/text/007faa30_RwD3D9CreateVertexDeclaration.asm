.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern unk_c97c58:byte
extern unk_c97c5c:byte
extern unk_c97c60:byte
public _RwD3D9CreateVertexDeclaration
public loc_7faa45
public loc_7faa51
public loc_7faa66
public loc_7faa7d
public loc_7faa94
public loc_7faa9c
public loc_7faad4
public loc_7faade
public loc_7faae8
public loc_7faaff
public loc_7fab04
public loc_7fabad
public loc_7fabc1
public loc_7fabdf
public loc_7fabf3
.text segment byte public use32 'CODE'
_RwD3D9CreateVertexDeclaration:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
mov cl, byte ptr [ebp + 4]
lea eax, [ebp + 4]
cmp cl, 011h
je short loc_7faa51
loc_7faa45:
mov cl, byte ptr [eax + 8]
add eax, 8
inc edi
cmp cl, 011h
jne short loc_7faa45
loc_7faa51:
mov ebx, dword ptr ds:[unk_c97c58]
inc edi
xor edx, edx
test ebx, ebx
jbe short loc_7faa9c
mov eax, dword ptr ds:[unk_c97c60]
lea esi, [eax + 8]
loc_7faa66:
cmp dword ptr [esi - 4], edi
jne short loc_7faade
lea ecx, [edi*8]
mov eax, ebp
shr ecx, 2
je short loc_7faa94
mov ebx, dword ptr [esi]
sub ebx, ebp
loc_7faa7d:
mov ebp, dword ptr [ebx + eax*1]
cmp ebp, dword ptr [eax]
jne short loc_7faad4
add eax, 4
dec ecx
jne short loc_7faa7d
mov ebx, dword ptr ds:[unk_c97c58]
mov ebp, dword ptr [esp + 014h]
loc_7faa94:
cmp edx, ebx
jb near ptr loc_7fabc1
loc_7faa9c:
mov eax, dword ptr ds:[unk_c97c5c]
cmp ebx, eax
jb short loc_7fab04
mov ecx, dword ptr ds:[unk_c97c60]
add eax, 010h
test ecx, ecx
mov dword ptr ds:[unk_c97c5c], eax
push 01040411h
jne short loc_7faae8
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + eax*2]
shl ecx, 2
push ecx
call dword ptr [edx + 0134h]
add esp, 8
jmp short loc_7faaff
loc_7faad4:
mov ebx, dword ptr ds:[unk_c97c58]
mov ebp, dword ptr [esp + 014h]
loc_7faade:
inc edx
add esi, 0Ch
cmp edx, ebx
jb short loc_7faa66
jmp short loc_7faa9c
loc_7faae8:
lea eax, [eax + eax*2]
shl eax, 2
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 013Ch]
add esp, 0Ch
loc_7faaff:
mov dword ptr ds:[unk_c97c60], eax
loc_7fab04:
mov eax, dword ptr ds:[__RwD3DDevice]
mov ebx, dword ptr [esp + 018h]
push ebx
push ebp
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 0158h]
test eax, eax
jl near ptr loc_7fabad
mov eax, dword ptr ds:[unk_c97c58]
mov edx, dword ptr ds:[unk_c97c60]
mov ecx, dword ptr [ebx]
push 040411h
lea eax, [eax + eax*2]
mov dword ptr [edx + eax*4], ecx
mov eax, dword ptr ds:[unk_c97c58]
mov ecx, dword ptr ds:[unk_c97c60]
lea eax, [eax + eax*2]
mov dword ptr [ecx + eax*4 + 4], edi
mov edx, dword ptr ds:[_RwEngineInstance]
shl edi, 3
push edi
call dword ptr [edx + 0134h]
mov ecx, dword ptr ds:[unk_c97c58]
mov edx, dword ptr ds:[unk_c97c60]
mov esi, ebp
add esp, 8
lea ecx, [ecx + ecx*2]
mov dword ptr [edx + ecx*4 + 8], eax
mov eax, dword ptr ds:[unk_c97c58]
mov edx, dword ptr ds:[unk_c97c60]
mov ecx, edi
lea eax, [eax + eax*2]
mov edi, dword ptr [edx + eax*4 + 8]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr ds:[unk_c97c58]
pop edi
inc eax
pop esi
mov dword ptr ds:[unk_c97c58], eax
mov ecx, dword ptr [ebx]
xor eax, eax
pop ebp
test ecx, ecx
setne al
pop ebx
ret
loc_7fabad:
mov dword ptr [ebx], 0
mov ecx, dword ptr [ebx]
xor eax, eax
pop edi
test ecx, ecx
pop esi
pop ebp
setne al
pop ebx
ret
loc_7fabc1:
mov ecx, dword ptr ds:[unk_c97c60]
lea esi, [edx + edx*2]
shl esi, 2
lea eax, [esi + ecx*1]
mov ecx, dword ptr [esi + ecx*1]
test ecx, ecx
je short loc_7fabdf
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 4]
jmp short loc_7fabf3
loc_7fabdf:
mov ecx, dword ptr ds:[__RwD3DDevice]
push eax
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ecx]
push eax
push ecx
call dword ptr [edx + 0158h]
loc_7fabf3:
mov ecx, dword ptr ds:[unk_c97c60]
mov ebx, dword ptr [esp + 018h]
xor eax, eax
pop edi
mov edx, dword ptr [esi + ecx*1]
pop esi
mov ecx, edx
mov dword ptr [ebx], edx
test ecx, ecx
pop ebp
pop ebx
setne al
ret
.text ends
end
