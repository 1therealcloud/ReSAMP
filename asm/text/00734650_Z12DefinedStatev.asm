.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
public _Z12DefinedStatev
.text segment byte public use32 'CODE'
_Z12DefinedStatev:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 5
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0FF000000h
push 0Dh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [ecx + 020h]
movzx edx, word ptr ds:[unk_b7c4ca]
movzx eax, word ptr ds:[unk_b7c4cc]
movzx ecx, word ptr ds:[unk_b7c4ce]
or edx, 0FFFFFF00h
shl edx, 8
or edx, eax
shl edx, 8
or edx, ecx
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
push 0Fh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 010h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 01Dh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 01Eh
call dword ptr [eax + 020h]
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
