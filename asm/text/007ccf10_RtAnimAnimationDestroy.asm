.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RtAnimAnimationDestroy
.text segment byte public use32 'CODE'
_RtAnimAnimationDestroy:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
