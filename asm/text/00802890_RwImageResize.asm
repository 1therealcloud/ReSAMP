.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _RwImageResize
public loc_8028c5
public loc_8028d5
public loc_802942
public loc_80296a
public loc_802977
public loc_802984
public loc_8029a5
public loc_8029d7
public loc_8029fb
public loc_802a13
.text segment byte public use32 'CODE'
_RwImageResize:
sub esp, 014h
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
push esi
push edi
test byte ptr [ebp], 1
je near ptr loc_8029fb
mov eax, dword ptr [ebp + 014h]
xor edi, edi
cmp eax, edi
je near ptr loc_8029fb
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, 4
je short loc_8028c5
cmp ebx, 8
je short loc_8028c5
mov dword ptr [esp + 028h], edi
jmp short loc_8028d5
loc_8028c5:
mov edi, 1
mov ecx, ebx
mov dword ptr [esp + 028h], edi
shl edi, cl
shl edi, 2
loc_8028d5:
add ebx, 7
push 030018h
sar ebx, 3
imul ebx, dword ptr [esp + 030h]
add ebx, 3
and ebx, 0FFFFFFFCh
mov esi, ebx
imul esi, dword ptr [esp + 034h]
lea eax, [esi + edi*1]
mov dword ptr [esp + 01Ch], eax
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
add esp, 8
mov dword ptr [esp + 01Ch], eax
test eax, eax
jne short loc_802942
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 1
push ecx
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_802942:
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
je near ptr loc_802a13
lea edx, [eax + esi*1]
mov esi, dword ptr [ebp + 018h]
mov ecx, edi
mov dword ptr [esp + 018h], edx
mov edi, edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_80296a:
mov ecx, dword ptr [ebp + 4]
mov esi, dword ptr [esp + 02Ch]
cmp esi, ecx
jl short loc_802977
mov esi, ecx
loc_802977:
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esp + 030h]
cmp edx, ecx
jge short loc_802984
mov ecx, edx
loc_802984:
mov edx, dword ptr [ebp + 0Ch]
mov edi, eax
add edx, 7
mov dword ptr [esp + 028h], edi
sar edx, 3
imul edx, esi
mov esi, dword ptr [ebp + 014h]
test ecx, ecx
mov dword ptr [esp + 010h], esi
jle short loc_8029d7
mov dword ptr [esp + 014h], ecx
loc_8029a5:
mov ecx, edx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 014h]
and ecx, 3
rep movsb
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 010h]
add edi, ebx
add esi, ecx
dec eax
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], eax
jne short loc_8029a5
loc_8029d7:
mov ecx, dword ptr [ebp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
add esp, 4
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp + 018h], ecx
mov dword ptr [ebp + 010h], ebx
loc_8029fb:
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ebp + 8], eax
pop edi
mov dword ptr [ebp + 4], edx
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_802a13:
mov dword ptr [esp + 018h], 0
jmp near ptr loc_80296a
.text ends
end
