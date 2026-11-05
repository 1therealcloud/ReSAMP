.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
extern __unlock:near
extern unk_c9ac68:byte
public ?_set_new_handler@@YAP6AHI@ZP6AHI@Z@Z
.text segment byte public use32 'CODE'
?_set_new_handler@@YAP6AHI@ZP6AHI@Z@Z:
push esi
push 4
call near ptr __lock
mov eax, dword ptr [esp + 0Ch]
mov esi, dword ptr ds:[unk_c9ac68]
push 4
mov dword ptr ds:[unk_c9ac68], eax
call near ptr __unlock
pop ecx
pop ecx
mov eax, esi
pop esi
ret
mov eax, dword ptr ds:[unk_c9ac68]
ret
.text ends
end
