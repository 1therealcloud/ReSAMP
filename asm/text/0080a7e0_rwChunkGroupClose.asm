.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c9a6f8:byte
extern unk_c9a6fc:byte
public __rwChunkGroupClose
public loc_80a7fb
.text segment byte public use32 'CODE'
__rwChunkGroupClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a6f8]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_80a7fb
push eax
call near ptr _RwFreeListDestroy
add esp, 4
loc_80a7fb:
mov eax, dword ptr ds:[unk_c9a6fc]
dec eax
mov dword ptr ds:[unk_c9a6fc], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
