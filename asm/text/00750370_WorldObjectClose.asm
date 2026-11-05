.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c9259c:byte
extern unk_c925a0:byte
public _WorldObjectClose
public loc_75039f
public loc_7503cd
.text segment byte public use32 'CODE'
_WorldObjectClose:
mov eax, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + ecx*1 + 4]
test eax, eax
je short loc_75039f
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9259c]
add esp, 4
mov dword ptr [eax + edx*1 + 4], 0
loc_75039f:
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1]
test eax, eax
je short loc_7503cd
push eax
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
add esp, 4
mov dword ptr [ecx + eax*1], 0
loc_7503cd:
mov eax, dword ptr ds:[unk_c925a0]
dec eax
mov dword ptr ds:[unk_c925a0], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h
.text ends
end
