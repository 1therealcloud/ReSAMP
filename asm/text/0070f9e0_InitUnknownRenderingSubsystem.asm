.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetStencilClear:near
extern unk_c6a168:byte
extern unk_c6a16c:byte
extern unk_c6a17c:byte
extern unk_c6a198:byte
extern unk_c6a19c:byte
extern unk_c6a19e:byte
extern unk_c6a1a0:byte
extern unk_c6a1a4:byte
extern unk_c6a1a8:byte
extern unk_c6a1ac:byte
extern unk_c6a1b0:byte
extern unk_c6a1b4:byte
public InitUnknownRenderingSubsystem
public loc_70fa00
public loc_70fa34
public loc_70fa40
public loc_70fa4a
.text segment byte public use32 'CODE'
InitUnknownRenderingSubsystem:
push ebx
xor ebx, ebx
push ebx
call near ptr _RwD3D9SetStencilClear
add esp, 4
mov dword ptr ds:[unk_c6a168], offset unk_c6a198
mov dword ptr ds:[unk_c6a16c], ebx
xor ecx, ecx
mov edi, edi
loc_70fa00:
mov eax, ecx
imul eax, eax, 01Ch
cmp ecx, ebx
mov dword ptr [eax + unk_c6a198], ebx
mov word ptr [eax + unk_c6a19c], bx
mov byte ptr [eax + unk_c6a19e], bl
mov dword ptr [eax + unk_c6a1a4], ebx
mov dword ptr [eax + unk_c6a1a0], ebx
mov dword ptr [eax + unk_c6a1a8], ebx
jne short loc_70fa4a
mov dword ptr [eax + unk_c6a1b0], ebx
loc_70fa34:
lea edx, [eax + unk_c6a1b4]
mov dword ptr [eax + unk_c6a1ac], edx
loc_70fa40:
inc ecx
cmp ecx, 040h
jl short loc_70fa00
mov al, 1
pop ebx
ret
loc_70fa4a:
cmp ecx, 03Fh
lea edx, [eax + unk_c6a17c]
mov dword ptr [eax + unk_c6a1b0], edx
jne short loc_70fa34
mov dword ptr [eax + unk_c6a1ac], ebx
jmp short loc_70fa40
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
