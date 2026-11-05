.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpMeshHeaderCreate
.text segment byte public use32 'CODE'
__rpMeshHeaderCreate:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030502h
push eax
call dword ptr [ecx + 0134h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
