.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpMaterialListAlloc
.text segment byte public use32 'CODE'
__rpMaterialListAlloc:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
push 01030008h
lea ecx, [eax*4]
push ecx
call dword ptr [edx + 0134h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
