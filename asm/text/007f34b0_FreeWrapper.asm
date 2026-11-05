.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _FreeWrapper
.text segment byte public use32 'CODE'
_FreeWrapper:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov eax, dword ptr [esp + 8]
add esp, 4
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
