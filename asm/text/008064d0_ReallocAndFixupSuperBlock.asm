.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _ReallocAndFixupSuperBlock
public loc_80651a
public loc_806526
public loc_80652e
public loc_806541
public loc_806554
public loc_806567
public loc_80657a
public loc_80658d
public loc_8065a0
public loc_8065a6
public loc_8065b2
.text segment byte public use32 'CODE'
_ReallocAndFixupSuperBlock:
sub esp, 8
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 01040409h
mov edi, dword ptr [esi + 020h]
push ebx
push edi
call dword ptr [eax + 013Ch]
add esp, 0Ch
test eax, eax
je near ptr loc_8065b2
mov edx, dword ptr [esi + 4]
mov ecx, eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi + 014h]
sub ecx, edi
test eax, eax
mov dword ptr [esi + 024h], ebx
je short loc_80651a
add eax, ecx
mov dword ptr [esi + 014h], eax
loc_80651a:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_806526
add eax, ecx
mov dword ptr [esi + 01Ch], eax
loc_806526:
test edx, edx
jbe short loc_8065a6
xor eax, eax
mov ebx, edx
loc_80652e:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 8]
lea edx, [eax + edx*1 + 8]
test edi, edi
je short loc_806541
add edi, ecx
mov dword ptr [edx], edi
loc_806541:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 0Ch]
lea edx, [eax + edx*1 + 0Ch]
test edi, edi
je short loc_806554
add edi, ecx
mov dword ptr [edx], edi
loc_806554:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 010h]
lea edx, [eax + edx*1 + 010h]
test edi, edi
je short loc_806567
add edi, ecx
mov dword ptr [edx], edi
loc_806567:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 014h]
lea edx, [eax + edx*1 + 014h]
test edi, edi
je short loc_80657a
add edi, ecx
mov dword ptr [edx], edi
loc_80657a:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 018h]
lea edx, [eax + edx*1 + 018h]
test edi, edi
je short loc_80658d
add edi, ecx
mov dword ptr [edx], edi
loc_80658d:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + edx*1 + 01Ch]
lea edx, [eax + edx*1 + 01Ch]
test edi, edi
je short loc_8065a0
add edi, ecx
mov dword ptr [edx], edi
loc_8065a0:
add eax, 028h
dec ebx
jne short loc_80652e
loc_8065a6:
pop edi
pop esi
mov eax, 1
pop ebx
add esp, 8
ret
loc_8065b2:
push ebx
push 080000013h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h
.text ends
end
