.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _MallocWrapper
.text segment byte public use32 'CODE'
_MallocWrapper:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], edx
jmp dword ptr [eax + 0134h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
