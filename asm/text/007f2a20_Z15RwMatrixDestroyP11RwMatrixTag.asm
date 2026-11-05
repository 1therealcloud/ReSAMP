.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public _Z15RwMatrixDestroyP11RwMatrixTag
.text segment byte public use32 'CODE'
_Z15RwMatrixDestroyP11RwMatrixTag:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c979bc]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
