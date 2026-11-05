.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _RxHeapDestroy:near
extern unk_c9a6ac:byte
extern unk_c9a6b0:byte
extern unk_c9bc60:byte
public __rxPipelineClose
public loc_804fb2
.text segment byte public use32 'CODE'
__rxPipelineClose:
mov eax, dword ptr ds:[unk_c9a6ac]
test eax, eax
je short loc_804fb2
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
mov dword ptr [ecx + eax*1], 0
mov edx, dword ptr ds:[unk_c9a6b0]
push edx
call near ptr _RxHeapDestroy
add esp, 8
mov dword ptr ds:[unk_c9a6b0], 0
mov dword ptr ds:[unk_c9a6ac], 0
loc_804fb2:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
