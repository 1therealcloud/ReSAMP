.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RxHeapDestroy
public loc_809f56
public loc_809f5e
public loc_809f78
public loc_809f88
.text segment byte public use32 'CODE'
_RxHeapDestroy:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je short loc_809f88
mov eax, dword ptr [edi + 0Ch]
test eax, eax
je short loc_809f56
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [edi + 0Ch], 0
loc_809f56:
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_809f78
push esi
loc_809f5e:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [eax + 8]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov eax, esi
test esi, esi
jne short loc_809f5e
pop esi
loc_809f78:
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 4
loc_809f88:
pop edi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
