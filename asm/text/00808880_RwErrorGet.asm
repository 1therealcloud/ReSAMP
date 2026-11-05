.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a6f0:byte
public _RwErrorGet
.text segment byte public use32 'CODE'
_RwErrorGet:
mov ecx, dword ptr ds:[unk_c9a6f0]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + edx*1]
mov dword ptr [eax], edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [ecx + edx*1 + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_c9a6f0]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + ecx*1], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a6f0]
mov dword ptr [ecx + edx*1 + 4], 080000000h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
