.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeListCreate:near
extern _HCalloc:near
extern _HMalloc:near
extern _HRealloc:near
extern _RwEngineInstance:byte
extern _free:near
extern _masterFreeListPtr:byte
extern unk_c9a604:byte
extern unk_c9a608:byte
extern unk_c9a60c:byte
extern unk_c9a630:byte
public _Z13_rwMemoryOpenPK17RwMemoryFunctions
public loc_802012
public loc_802058
.text segment byte public use32 'CODE'
_Z13_rwMemoryOpenPK17RwMemoryFunctions:
push 040000h
push offset unk_c9a60c
push 0
push 4
mov eax, offset unk_c9a604
push 010h
push 024h
mov dword ptr ds:[unk_c9a604], eax
mov dword ptr ds:[unk_c9a608], eax
mov dword ptr ds:[unk_c9a630], 1
call near ptr _FreeListCreate
add esp, 018h
mov dword ptr ds:[_masterFreeListPtr], eax
test eax, eax
jne short loc_802012
mov dword ptr ds:[unk_c9a630], eax
ret
loc_802012:
mov ecx, dword ptr [eax + 020h]
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr ds:[_masterFreeListPtr]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [eax + 020h]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr ds:[_RwEngineInstance]
test eax, eax
je short loc_802058
mov edx, dword ptr [eax]
add ecx, 0134h
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, 1
ret
loc_802058:
mov dword ptr [ecx + 0134h], offset _HMalloc
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0138h], offset _free
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 013Ch], offset _HRealloc
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, 1
mov dword ptr [ecx + 0140h], offset _HCalloc
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
