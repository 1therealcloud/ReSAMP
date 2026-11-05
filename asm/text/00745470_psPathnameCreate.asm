.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN10CMemoryMgr6MallocEj:near
public _psPathnameCreate
public loc_7454c0
public loc_7454d8
.text segment byte public use32 'CODE'
_psPathnameCreate:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 0
push edi
call dword ptr [eax + 0120h]
add esp, 4
inc eax
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov esi, eax
add esp, 8
test esi, esi
je short loc_7454d8
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
push esi
call dword ptr [ecx + 0F8h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 02Fh
push esi
call dword ptr [edx + 010Ch]
add esp, 010h
test eax, eax
je short loc_7454d8
jmp short loc_7454c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7454c0:
mov byte ptr [eax], 05Ch
mov eax, dword ptr ds:[_RwEngineInstance]
push 02Fh
push esi
call dword ptr [eax + 010Ch]
add esp, 8
test eax, eax
jne short loc_7454c0
loc_7454d8:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
