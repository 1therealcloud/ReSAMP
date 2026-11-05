.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _rwDestroyEntry
public loc_808410
.text segment byte public use32 'CODE'
_rwDestroyEntry:
mov ecx, dword ptr [esp + 4]
push esi
xor edx, edx
mov eax, dword ptr [ecx + 038h]
cmp dword ptr [eax + 010h], edx
je short loc_808410
mov esi, dword ptr [eax + 4]
mov dword ptr [eax], esi
mov eax, dword ptr [ecx + 038h]
mov dword ptr [eax + 010h], edx
mov eax, dword ptr [ecx + 038h]
mov dword ptr [eax + 014h], edx
loc_808410:
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
mov ecx, dword ptr [esp + 010h]
push ecx
call dword ptr [edx + 0148h]
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
