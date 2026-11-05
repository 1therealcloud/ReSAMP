.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public __rwMatrixSetOptimizations
.text segment byte public use32 'CODE'
__rwMatrixSetOptimizations:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c979bc]
mov eax, dword ptr [esp + 4]
mov dword ptr [edx + ecx*1 + 4], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
