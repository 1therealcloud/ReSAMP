.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public _RwEngineGetMatrixTolerances
.text segment byte public use32 'CODE'
_RwEngineGetMatrixTolerances:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
lea edx, [ecx + eax*1 + 0Ch]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
