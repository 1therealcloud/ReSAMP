.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__OutputDebugStringA@4:byte
extern unk_874814:byte
public _psDebugMessageHandler
.text segment byte public use32 'CODE'
_psDebugMessageHandler:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr ds:[__imp__OutputDebugStringA@4]
push eax
call esi
push offset unk_874814
call esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
