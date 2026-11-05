.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c925a4:byte
public _WorldCameraBeginUpdate
.text segment byte public use32 'CODE'
_WorldCameraBeginUpdate:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c925a4]
add eax, ecx
push esi
mov esi, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 4], edx
mov edx, dword ptr ds:[_RwEngineInstance]
pop esi
inc word ptr [edx + 8]
jmp dword ptr [eax + 010h]
db 090h,090h,090h,090h,090h,090h
.text ends
end
