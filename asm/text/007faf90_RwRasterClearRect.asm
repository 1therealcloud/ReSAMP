.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwRasterClearRect
.text segment byte public use32 'CODE'
_RwRasterClearRect:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push ecx
push 0
call dword ptr [edx + 07Ch]
add esp, 0Ch
mov eax, 1
ret
db 090h,090h
.text ends
end
