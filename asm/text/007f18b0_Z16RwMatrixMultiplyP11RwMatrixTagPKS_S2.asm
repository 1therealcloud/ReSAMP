.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
public loc_7f18ed
public loc_7f1905
.text segment byte public use32 'CODE'
_Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:
mov ecx, dword ptr ds:[unk_c979bc]
mov edx, dword ptr [esp + 8]
push ebx
push ebp
mov ebp, dword ptr ds:[_RwEngineInstance]
mov ebx, dword ptr [edx + 0Ch]
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + ebp*1 + 4]
push edi
mov edi, dword ptr [esi + 0Ch]
and eax, 020000h
db 085h,0C3h ; test ebx, eax
je short loc_7f18ed
mov eax, dword ptr [esp + 014h]
mov ecx, 010h
mov edi, eax
rep movsd
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7f18ed:
db 085h,0C7h ; test edi, eax
je short loc_7f1905
mov eax, dword ptr [esp + 014h]
mov ecx, 010h
mov esi, edx
mov edi, eax
rep movsd
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7f1905:
push esi
mov esi, dword ptr [esp + 018h]
push edx
push esi
call dword ptr [ecx + ebp*1 + 8]
add esp, 0Ch
and edi, ebx
mov dword ptr [esi + 0Ch], edi
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
