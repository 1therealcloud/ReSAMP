.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesEmptyArena:near
extern __rwResHeapClose:near
extern unk_c9bc58:byte
extern unk_c9bc5c:byte
public __rwResourcesClose
.text segment byte public use32 'CODE'
__rwResourcesClose:
call near ptr _RwResourcesEmptyArena
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 0Ch]
push edx
call near ptr __rwResHeapClose
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr [ecx + eax*1 + 0Ch]
push edx
call dword ptr [eax + 0138h]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
add esp, 8
mov dword ptr [ecx + eax*1 + 0Ch], 0
mov eax, dword ptr ds:[unk_c9bc5c]
dec eax
mov dword ptr ds:[unk_c9bc5c], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
