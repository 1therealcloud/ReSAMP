.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_59e480:near
public _ZN14BreakManager_c6RenderEh
public loc_59e6e3
public loc_59e6f2
.text segment byte public use32 'CODE'
_ZN14BreakManager_c6RenderEh:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
push 1
push 0Ch
mov esi, ecx
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ebx, dword ptr [esp + 030h]
add esp, 020h
mov edi, 040h
loc_59e6e3:
mov al, byte ptr [esi + 1]
test al, al
je short loc_59e6f2
push ebx
mov ecx, esi
call near ptr sub_59e480
loc_59e6f2:
add esi, 020h
dec edi
jne short loc_59e6e3
pop edi
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
