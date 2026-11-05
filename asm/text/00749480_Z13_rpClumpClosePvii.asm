.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpTidyDestroyAtomic:near
extern _ClumpTidyDestroyClump:near
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _RwFreeListForAllUsed:near
extern unk_c924ac:byte
extern unk_c924b0:byte
public _Z13_rpClumpClosePvii
.text segment byte public use32 'CODE'
_Z13_rpClumpClosePvii:
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push offset _ClumpTidyDestroyClump
mov edx, dword ptr [eax + ecx*1 + 4]
push edx
call near ptr _RwFreeListForAllUsed
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push offset _ClumpTidyDestroyAtomic
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListForAllUsed
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 4]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 020h
mov dword ptr [eax + ecx*1], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c924ac]
mov dword ptr [eax + edx*1 + 4], 0
mov eax, dword ptr ds:[unk_c924b0]
dec eax
mov dword ptr ds:[unk_c924b0], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
