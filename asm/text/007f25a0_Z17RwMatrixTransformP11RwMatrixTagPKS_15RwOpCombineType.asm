.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aInvalidCombina:byte
extern unk_c979bc:byte
public _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
public loc_7f25f0
public loc_7f2639
public loc_7f2661
public loc_7f2665
public loc_7f26b0
public loc_7f26d6
public loc_7f26d8
public loc_7f2701
.text segment byte public use32 'CODE'
_Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:
mov eax, dword ptr [esp + 0Ch]
sub esp, 048h
sub eax, 0
push ebx
push ebp
push esi
push edi
je near ptr loc_7f2701
dec eax
je near ptr loc_7f2665
dec eax
je short loc_7f25f0
push offset aInvalidCombina
push 080000003h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f25f0:
mov ecx, dword ptr ds:[unk_c979bc]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ebp, dword ptr [esp + 05Ch]
mov esi, dword ptr [esp + 060h]
mov eax, dword ptr [ecx + edx*1 + 4]
mov ebx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [esi + 0Ch]
and eax, 020000h
db 085h,0C3h ; test ebx, eax
je short loc_7f2639
mov ecx, 010h
lea edi, [esp + 018h]
rep movsd
lea esi, [esp + 018h]
mov edi, ebp
mov ecx, 010h
mov eax, ebp
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f2639:
db 085h,0C7h ; test edi, eax
je short loc_7f2661
mov ecx, 010h
mov esi, ebp
lea edi, [esp + 018h]
mov eax, ebp
rep movsd
lea esi, [esp + 018h]
mov edi, ebp
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f2661:
push esi
push ebp
jmp short loc_7f26d8
loc_7f2665:
mov ecx, dword ptr ds:[unk_c979bc]
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esp + 060h]
mov ebp, dword ptr [esp + 05Ch]
mov eax, dword ptr [ecx + edx*1 + 4]
mov ebx, dword ptr [esi + 0Ch]
mov edi, dword ptr [ebp + 0Ch]
and eax, 020000h
db 085h,0C3h ; test ebx, eax
je short loc_7f26b0
mov ecx, 010h
mov esi, ebp
lea edi, [esp + 018h]
mov eax, ebp
rep movsd
lea esi, [esp + 018h]
mov edi, ebp
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f26b0:
db 085h,0C7h ; test edi, eax
je short loc_7f26d6
mov ecx, 010h
lea edi, [esp + 018h]
rep movsd
lea esi, [esp + 018h]
mov edi, ebp
mov ecx, 010h
mov eax, ebp
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f26d6:
push ebp
push esi
loc_7f26d8:
lea eax, [esp + 020h]
push eax
call dword ptr [ecx + edx*1 + 8]
add esp, 0Ch
and edi, ebx
mov dword ptr [esp + 024h], edi
lea esi, [esp + 018h]
mov edi, ebp
mov ecx, 010h
rep movsd
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_7f2701:
mov eax, dword ptr [esp + 05Ch]
mov esi, dword ptr [esp + 060h]
mov edi, eax
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
