.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern __rpSkinPipelinesDestroy:near
extern unk_c978b0:byte
extern unk_c978b8:byte
extern unk_c978c0:byte
public _SkinClose
public loc_7c69e7
.text segment byte public use32 'CODE'
_SkinClose:
mov eax, dword ptr ds:[unk_c978c0]
dec eax
mov dword ptr ds:[unk_c978c0], eax
jne short loc_7c69e7
call near ptr __rpSkinPipelinesDestroy
mov eax, dword ptr ds:[unk_c978b8]
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[unk_c978b0]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
mov dword ptr ds:[unk_c978b8], 0
call dword ptr [edx + 0138h]
add esp, 8
mov dword ptr ds:[unk_c978b0], 0
loc_7c69e7:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h
.text ends
end
