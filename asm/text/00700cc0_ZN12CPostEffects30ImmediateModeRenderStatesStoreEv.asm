.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c40280:byte
extern unk_c40284:byte
extern unk_c40288:byte
extern unk_c4028c:byte
extern unk_c40290:byte
extern unk_c40294:byte
extern unk_c40298:byte
extern unk_c4029c:byte
extern unk_c402a0:byte
extern unk_c402a4:byte
public _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
.text segment byte public use32 'CODE'
_ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push offset unk_c40280
push 0Ah
call dword ptr [eax + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40284
push 0Bh
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40288
push 0Eh
call dword ptr [edx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push offset unk_c4028c
push 014h
call dword ptr [eax + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40290
push 6
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40294
push 8
call dword ptr [edx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push offset unk_c40298
push 7
call dword ptr [eax + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset unk_c4029c
push 0Ch
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push offset unk_c402a0
push 2
call dword ptr [edx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push offset unk_c402a4
push 9
call dword ptr [eax + 024h]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
