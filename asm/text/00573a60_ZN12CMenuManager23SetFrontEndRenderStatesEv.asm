.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _ZN12CMenuManager23SetFrontEndRenderStatesEv
.text segment byte public use32 'CODE'
_ZN12CMenuManager23SetFrontEndRenderStatesEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 0
push 1
call dword ptr [edx + 020h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
