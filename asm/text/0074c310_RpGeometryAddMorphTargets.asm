.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _RpGeometryAddMorphTargets
public loc_74c32d
public loc_74c340
public loc_74c3a1
public loc_74c3c9
public loc_74c3d2
public loc_74c3d4
public loc_74c3f9
public loc_74c435
public loc_74c444
public loc_74c45b
public loc_74c478
public loc_74c485
.text segment byte public use32 'CODE'
_RpGeometryAddMorphTargets:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov ecx, dword ptr [esi + 8]
test ecx, 01000000h
je short loc_74c32d
mov ebp, 01Ch
jmp short loc_74c340
loc_74c32d:
mov eax, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
shl eax, 2
test cl, 010h
lea ebp, [eax + 01Ch]
je short loc_74c340
add ebp, eax
loc_74c340:
mov edi, dword ptr [esi + 018h]
mov edx, dword ptr [esp + 020h]
add edi, edx
mov eax, dword ptr [esi + 05Ch]
imul edi, ebp
xor ebx, ebx
push 03000Fh
cmp eax, ebx
push edi
je near ptr loc_74c485
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 013Ch]
add esp, 0Ch
cmp eax, ebx
jne short loc_74c3a1
push edi
push 080000013h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
or eax, 0FFFFFFFFh
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_74c3a1:
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esi + 018h]
mov edx, edi
lea ebx, [ecx*8]
imul edx, ebp
sub ebx, ecx
lea ecx, [ebp - 01Ch]
imul ecx, edi
lea edx, [edx + eax*1 - 1]
test ecx, ecx
lea ebx, [edx + ebx*4]
je short loc_74c3d2
mov edi, ecx
loc_74c3c9:
mov cl, byte ptr [edx]
mov byte ptr [ebx], cl
dec ebx
dec edx
dec edi
jne short loc_74c3c9
loc_74c3d2:
xor ebx, ebx
loc_74c3d4:
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esi + 018h]
add ecx, edi
xor ebp, ebp
mov edx, ecx
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 05Ch], eax
lea ecx, [edx*8]
sub ecx, edx
cmp edx, ebx
lea ecx, [eax + ecx*4]
jle short loc_74c444
xor edi, edi
loc_74c3f9:
mov eax, dword ptr [esi + 05Ch]
mov dword ptr [eax + edi*1 + 014h], ebx
add eax, edi
mov dword ptr [eax + 018h], ebx
mov edx, dword ptr [esi + 8]
test edx, 01000000h
jne short loc_74c435
cmp dword ptr [esi + 014h], ebx
je short loc_74c435
mov dword ptr [eax + 014h], ecx
mov edx, dword ptr [esi + 014h]
lea edx, [edx + edx*2]
lea ecx, [ecx + edx*4]
mov dl, byte ptr [esi + 8]
test dl, 010h
je short loc_74c435
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
loc_74c435:
mov eax, dword ptr [esi + 018h]
inc ebp
add edi, 01Ch
cmp ebp, eax
jl short loc_74c3f9
mov edi, dword ptr [esp + 020h]
loc_74c444:
mov eax, dword ptr [esi + 018h]
mov ecx, eax
sub ecx, edi
cmp ecx, eax
jge short loc_74c478
lea edx, [ecx*8]
sub edx, ecx
shl edx, 2
loc_74c45b:
mov eax, dword ptr [esi + 05Ch]
mov dword ptr [eax + edx*1 + 4], ebx
add eax, edx
inc ecx
add edx, 01Ch
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax], esi
cmp ecx, dword ptr [esi + 018h]
jl short loc_74c45b
loc_74c478:
mov eax, dword ptr [esi + 018h]
sub eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_74c485:
mov edx, dword ptr ds:[_RwEngineInstance]
call dword ptr [edx + 0134h]
add esp, 8
cmp eax, ebx
jne near ptr loc_74c3d4
push edi
push 080000013h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
or eax, 0FFFFFFFFh
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
