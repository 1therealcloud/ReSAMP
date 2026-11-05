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
public _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
.text segment byte public use32 'CODE'
_ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:
mov eax, dword ptr ds:[unk_c40280]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c40284]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[unk_c40288]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[unk_c4028c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 014h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c40290]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[unk_c40294]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[unk_c40298]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c4029c]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[unk_c402a0]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push ecx
push 2
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[unk_c402a4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 9
call dword ptr [ecx + 020h]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
