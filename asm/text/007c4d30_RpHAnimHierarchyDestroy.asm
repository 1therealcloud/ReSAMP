.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorDestroy:near
extern _RwEngineInstance:byte
extern unk_c9b8c8:byte
extern unk_c9b8cc:byte
public _RpHAnimHierarchyDestroy
public loc_7c4d57
public loc_7c4d69
public loc_7c4da3
.text segment byte public use32 'CODE'
_RpHAnimHierarchyDestroy:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov eax, dword ptr [esi]
mov edi, dword ptr [esi + 014h]
test al, 1
jne short loc_7c4d69
test al, 2
jne short loc_7c4d57
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_7c4d57:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 4
loc_7c4d69:
mov ecx, dword ptr [esi + 020h]
xor ebx, ebx
push ecx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], ebx
call near ptr _RtAnimInterpolatorDestroy
mov edx, dword ptr ds:[unk_c9b8cc]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edx
call dword ptr [eax + 0148h]
add esp, 0Ch
xor eax, eax
cmp edi, ebx
je short loc_7c4da3
mov ecx, dword ptr ds:[unk_c9b8c8]
mov dword ptr [ecx + edi*1 + 4], ebx
loc_7c4da3:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
