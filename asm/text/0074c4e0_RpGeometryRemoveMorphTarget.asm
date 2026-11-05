.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _RpGeometryRemoveMorphTarget
public loc_74c508
public loc_74c55a
public loc_74c56e
public loc_74c58e
public loc_74c59d
public loc_74c5d0
public loc_74c5f0
public loc_74c602
public loc_74c63b
public loc_74c66e
public loc_74c679
.text segment byte public use32 'CODE'
_RpGeometryRemoveMorphTarget:
sub esp, 010h
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov eax, dword ptr [ebp + 014h]
mov dl, byte ptr [ebp + 8]
lea eax, [eax + eax*2]
shl eax, 2
test dl, 010h
lea ecx, [eax + 01Ch]
mov dword ptr [esp + 0Ch], ecx
je short loc_74c508
add ecx, eax
mov dword ptr [esp + 0Ch], ecx
loc_74c508:
mov esi, dword ptr [ebp + 018h]
mov eax, dword ptr ds:[_RwEngineInstance]
dec esi
push 03000Fh
imul esi, ecx
push esi
call dword ptr [eax + 0134h]
mov edi, eax
add esp, 8
test edi, edi
mov dword ptr [esp + 014h], edi
jne short loc_74c55a
push esi
push 080000013h
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
add esp, 010h
ret
loc_74c55a:
mov eax, dword ptr [ebp + 018h]
xor edx, edx
xor ecx, ecx
push ebx
test eax, eax
mov dword ptr [esp + 024h], ecx
jle short loc_74c59d
xor eax, eax
mov ebx, edi
loc_74c56e:
cmp ecx, dword ptr [esp + 028h]
je short loc_74c58e
mov esi, dword ptr [ebp + 05Ch]
mov ecx, 7
add esi, eax
mov edi, ebx
rep movsd
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 024h]
inc edx
add ebx, 01Ch
loc_74c58e:
mov esi, dword ptr [ebp + 018h]
inc ecx
add eax, 01Ch
cmp ecx, esi
mov dword ptr [esp + 024h], ecx
jl short loc_74c56e
loc_74c59d:
mov eax, dword ptr [ebp + 018h]
mov esi, dword ptr [ebp + 05Ch]
lea ecx, [eax*8]
sub ecx, eax
lea esi, [esi + ecx*4]
lea ecx, [edx*8]
sub ecx, edx
xor edx, edx
test eax, eax
lea edi, [edi + ecx*4]
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 024h], edi
jle short loc_74c602
mov eax, dword ptr [esp + 010h]
add eax, -01Ch
loc_74c5d0:
cmp edx, dword ptr [esp + 028h]
je short loc_74c5f0
mov ecx, eax
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov edi, dword ptr [esp + 024h]
add edi, eax
mov dword ptr [esp + 024h], edi
loc_74c5f0:
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [ebp + 018h]
add esi, eax
inc edx
cmp edx, ecx
mov dword ptr [esp + 014h], esi
jl short loc_74c5d0
loc_74c602:
mov ecx, dword ptr [ebp + 05Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov edi, dword ptr [ebp + 018h]
add esp, 4
mov ecx, dword ptr [esp + 018h]
dec edi
mov eax, edi
mov dword ptr [ebp + 018h], edi
xor ebx, ebx
xor edi, edi
lea edx, [eax*8]
mov dword ptr [ebp + 05Ch], ecx
sub edx, eax
cmp eax, ebx
lea ecx, [ecx + edx*4]
jle short loc_74c679
xor esi, esi
loc_74c63b:
mov eax, dword ptr [ebp + 05Ch]
mov dword ptr [eax + esi*1 + 014h], ebx
add eax, esi
mov dword ptr [eax + 018h], ebx
mov edx, dword ptr [ebp + 014h]
cmp edx, ebx
je short loc_74c66e
mov dword ptr [eax + 014h], ecx
mov edx, dword ptr [ebp + 014h]
lea edx, [edx + edx*2]
lea ecx, [ecx + edx*4]
mov dl, byte ptr [ebp + 8]
test dl, 010h
je short loc_74c66e
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [ebp + 014h]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
loc_74c66e:
mov eax, dword ptr [ebp + 018h]
inc edi
add esi, 01Ch
cmp edi, eax
jl short loc_74c63b
loc_74c679:
pop ebx
pop edi
mov eax, ebp
pop esi
pop ebp
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
