.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a6f0:byte
extern unk_c9a6f4:byte
public __rwErrorOpen
.text segment byte public use32 'CODE'
__rwErrorOpen:
mov ecx, dword ptr ds:[unk_c9a6f4]
mov eax, dword ptr [esp + 8]
inc ecx
mov dword ptr ds:[unk_c9a6f0], eax
mov dword ptr ds:[unk_c9a6f4], ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + eax*1], 0
mov edx, dword ptr ds:[unk_c9a6f0]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + edx*1 + 4], 080000000h
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
