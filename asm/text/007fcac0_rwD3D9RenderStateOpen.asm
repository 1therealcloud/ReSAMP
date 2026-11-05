.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetSamplerState:near
extern _RwD3D9SetTextureStageState:near
extern __RwD3DDevice:byte
extern __rwD3D9RenderStateFlushCache:near
extern unk_c980fc:byte
extern unk_c98938:byte
extern unk_c98950:byte
extern unk_c98af8:byte
extern unk_c98b10:byte
extern unk_c98b40:byte
extern unk_c98e88:byte
extern unk_c98f10:byte
extern unk_c98f70:byte
extern unk_c98f74:byte
extern unk_c990b4:byte
extern unk_c991d4:byte
extern unk_c99208:byte
extern unk_c9920c:byte
extern unk_c99218:byte
extern unk_c9921c:byte
extern unk_c99240:byte
extern unk_c99244:byte
extern unk_c99288:byte
extern unk_c9928c:byte
extern unk_c992b0:byte
extern unk_c992b4:byte
extern unk_c992e0:byte
extern unk_c992e4:byte
extern unk_c992e8:byte
extern unk_c992ec:byte
extern unk_c99370:byte
extern unk_c99374:byte
extern unk_c99378:byte
extern unk_c9937c:byte
extern unk_c99380:byte
extern unk_c99384:byte
extern unk_c99388:byte
extern unk_c9938c:byte
extern unk_c99390:byte
extern unk_c99394:byte
extern unk_c99398:byte
extern unk_c9939c:byte
extern unk_c99630:byte
extern unk_c99634:byte
extern unk_c99860:byte
extern unk_c9a4c0:byte
extern unk_c9a4c4:byte
extern unk_c9a4c8:byte
extern unk_c9a4cc:byte
extern unk_c9a4d0:byte
extern unk_c9a4d4:byte
extern unk_c9a4d8:byte
extern unk_c9a4dc:byte
extern unk_c9a4e0:byte
extern unk_c9a4e4:byte
extern unk_c9a4e8:byte
extern unk_c9a4ec:byte
extern unk_c9a4f0:byte
extern unk_c9a4f4:byte
extern unk_c9a4f8:byte
extern unk_c9a4fc:byte
extern unk_c9a500:byte
extern unk_c9a504:byte
extern unk_c9a514:byte
extern unk_c9a5c8:byte
extern unk_c9a5cc:byte
extern unk_c9a5d0:byte
extern unk_c9a5d4:byte
extern unk_c9a5d8:byte
extern unk_c9a5dc:byte
extern unk_c9a5e0:byte
extern unk_c9a5ec:byte
extern unk_c9a5f0:byte
extern unk_c9a5f4:byte
extern unk_c9a5f8:byte
extern unk_c9a5fc:byte
extern unk_c9a600:byte
extern unk_c9bf24:byte
extern unk_c9bf40:byte
public __rwD3D9RenderStateOpen
public loc_7fcaf6
public loc_7fcb2e
public loc_7fcb33
public loc_7fcbd9
public loc_7fcc1f
public loc_7fcc2f
public loc_7fcc5e
public loc_7fcc71
public loc_7fcc91
public loc_7fccc0
public loc_7fccf6
public loc_7fcd30
public loc_7fcd5f
public loc_7fcd8e
public loc_7fcdca
public loc_7fcdf9
public loc_7fce28
public loc_7fce57
public loc_7fce8c
public loc_7fcebb
public loc_7fcf0c
public loc_7fcf0e
public loc_7fcf4d
public loc_7fcf62
public loc_7fcf79
public loc_7fcfd9
.text segment byte public use32 'CODE'
__rwD3D9RenderStateOpen:
push ebx
push ebp
push esi
or ebx, 0FFFFFFFFh
push edi
mov ecx, 0D2h
mov eax, ebx
mov edi, offset unk_c98e88
rep stosd
xor edx, edx
mov ecx, offset unk_c991d4
mov dword ptr ds:[unk_c98f10], edx
mov dword ptr ds:[unk_c990b4], edx
mov dword ptr ds:[unk_c98f70], edx
mov dword ptr ds:[unk_c98f74], edx
xor eax, eax
loc_7fcaf6:
mov esi, dword ptr [eax + unk_c98e88]
mov dword ptr [ecx], edx
mov dword ptr [ecx - 4], esi
add eax, 4
add ecx, 8
cmp eax, 0348h
jb short loc_7fcaf6
mov ecx, 0108h
mov eax, ebx
mov edi, offset unk_c99860
xor esi, esi
rep stosd
mov dword ptr ds:[unk_c9a5ec], esi
mov eax, offset unk_c980fc
mov edi, 8
loc_7fcb2e:
mov ecx, 021h
loc_7fcb33:
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], edx
add eax, 8
dec ecx
jne short loc_7fcb33
dec edi
jne short loc_7fcb2e
mov ecx, 070h
mov eax, ebx
mov edi, offset unk_c98938
mov ebp, 1
rep stosd
mov ecx, 011h
xor eax, eax
mov edi, offset unk_c98af8
mov dword ptr ds:[unk_c9a5fc], eax
rep stosd
mov dword ptr ds:[unk_c9a600], eax
mov dword ptr ds:[unk_c9a5d8], eax
mov dword ptr ds:[unk_c9a5dc], eax
mov dword ptr ds:[unk_c9a5e0], eax
mov eax, dword ptr ds:[unk_c992b0]
mov dword ptr ds:[unk_c9a5f0], edx
cmp eax, edx
mov dword ptr ds:[unk_c9a5f4], edx
mov dword ptr ds:[unk_c9a5f8], edx
mov dword ptr ds:[unk_c9a4f4], edx
mov dword ptr ds:[unk_c9a4f8], ebp
mov dword ptr ds:[unk_c9a4fc], 03F800000h
mov dword ptr ds:[unk_c9a500], edx
je short loc_7fcbd9
mov eax, dword ptr ds:[unk_c992b4]
mov dword ptr ds:[unk_c992b0], edx
cmp eax, edx
jne short loc_7fcbd9
mov esi, ebp
mov dword ptr ds:[unk_c992b4], ebp
mov dword ptr ds:[unk_c98b40], 01Ch
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcbd9:
mov eax, dword ptr ds:[unk_c9bf24]
test ah, 1
je short loc_7fcc2f
test eax, 0100000h
je short loc_7fcc2f
mov ecx, dword ptr ds:[unk_c992e8]
mov eax, 3
cmp ecx, eax
je short loc_7fcc1f
mov dword ptr ds:[unk_c992e8], eax
mov eax, dword ptr ds:[unk_c992ec]
cmp eax, edx
jne short loc_7fcc1f
mov dword ptr [esi*4 + unk_c98b40], 023h
inc esi
mov dword ptr ds:[unk_c992ec], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcc1f:
cmp dword ptr ds:[unk_c99630], edx
je short loc_7fcc91
mov dword ptr ds:[unk_c99630], edx
jmp short loc_7fcc71
loc_7fcc2f:
cmp dword ptr ds:[unk_c992e8], edx
je short loc_7fcc5e
mov eax, dword ptr ds:[unk_c992ec]
mov dword ptr ds:[unk_c992e8], edx
cmp eax, edx
jne short loc_7fcc5e
mov dword ptr [esi*4 + unk_c98b40], 023h
inc esi
mov dword ptr ds:[unk_c992ec], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcc5e:
cmp dword ptr ds:[unk_c99630], 3
je short loc_7fcc91
mov dword ptr ds:[unk_c99630], 3
loc_7fcc71:
cmp dword ptr ds:[unk_c99634], edx
jne short loc_7fcc91
mov dword ptr [esi*4 + unk_c98b40], 08Ch
inc esi
mov dword ptr ds:[unk_c99634], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcc91:
cmp dword ptr ds:[unk_c992e0], edx
je short loc_7fccc0
mov eax, dword ptr ds:[unk_c992e4]
mov dword ptr ds:[unk_c992e0], edx
cmp eax, edx
jne short loc_7fccc0
mov dword ptr [esi*4 + unk_c98b40], 022h
inc esi
mov dword ptr ds:[unk_c992e4], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fccc0:
mov ecx, dword ptr ds:[unk_c99218]
mov eax, 2
cmp ecx, eax
je short loc_7fccf6
mov ecx, dword ptr ds:[unk_c9921c]
mov dword ptr ds:[unk_c99218], eax
cmp ecx, edx
jne short loc_7fccf6
mov dword ptr [esi*4 + unk_c98b40], 9
inc esi
mov dword ptr ds:[unk_c9921c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fccf6:
mov ecx, dword ptr ds:[unk_c99288]
mov dword ptr ds:[unk_c9a504], eax
mov eax, 4
cmp ecx, eax
je short loc_7fcd30
mov dword ptr ds:[unk_c99288], eax
mov eax, dword ptr ds:[unk_c9928c]
cmp eax, edx
jne short loc_7fcd30
mov dword ptr [esi*4 + unk_c98b40], 017h
inc esi
mov dword ptr ds:[unk_c9928c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcd30:
cmp dword ptr ds:[unk_c99240], ebp
je short loc_7fcd5f
mov eax, dword ptr ds:[unk_c99244]
mov dword ptr ds:[unk_c99240], ebp
cmp eax, edx
jne short loc_7fcd5f
mov dword ptr [esi*4 + unk_c98b40], 0Eh
inc esi
mov dword ptr ds:[unk_c99244], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcd5f:
cmp dword ptr ds:[unk_c99208], ebp
je short loc_7fcd8e
mov eax, dword ptr ds:[unk_c9920c]
mov dword ptr ds:[unk_c99208], ebp
cmp eax, edx
jne short loc_7fcd8e
mov dword ptr [esi*4 + unk_c98b40], 7
inc esi
mov dword ptr ds:[unk_c9920c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcd8e:
mov eax, dword ptr ds:[unk_c99370]
mov dword ptr ds:[unk_c9a4c0], ebp
cmp eax, edx
mov dword ptr ds:[unk_c9a4c4], ebp
je short loc_7fcdca
mov eax, dword ptr ds:[unk_c99374]
mov dword ptr ds:[unk_c99370], edx
cmp eax, edx
jne short loc_7fcdca
mov dword ptr [esi*4 + unk_c98b40], 034h
inc esi
mov dword ptr ds:[unk_c99374], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcdca:
cmp dword ptr ds:[unk_c99378], ebp
je short loc_7fcdf9
mov eax, dword ptr ds:[unk_c9937c]
mov dword ptr ds:[unk_c99378], ebp
cmp eax, edx
jne short loc_7fcdf9
mov dword ptr [esi*4 + unk_c98b40], 035h
inc esi
mov dword ptr ds:[unk_c9937c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcdf9:
cmp dword ptr ds:[unk_c99380], ebp
je short loc_7fce28
mov eax, dword ptr ds:[unk_c99384]
mov dword ptr ds:[unk_c99380], ebp
cmp eax, edx
jne short loc_7fce28
mov dword ptr [esi*4 + unk_c98b40], 036h
inc esi
mov dword ptr ds:[unk_c99384], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fce28:
cmp dword ptr ds:[unk_c99388], ebp
je short loc_7fce57
mov eax, dword ptr ds:[unk_c9938c]
mov dword ptr ds:[unk_c99388], ebp
cmp eax, edx
jne short loc_7fce57
mov dword ptr [esi*4 + unk_c98b40], 037h
inc esi
mov dword ptr ds:[unk_c9938c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fce57:
mov eax, dword ptr ds:[unk_c99390]
mov edi, 8
cmp eax, edi
je short loc_7fce8c
mov eax, dword ptr ds:[unk_c99394]
mov dword ptr ds:[unk_c99390], edi
cmp eax, edx
jne short loc_7fce8c
mov dword ptr [esi*4 + unk_c98b40], 038h
inc esi
mov dword ptr ds:[unk_c99394], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fce8c:
cmp dword ptr ds:[unk_c99398], edx
je short loc_7fcebb
mov eax, dword ptr ds:[unk_c9939c]
mov dword ptr ds:[unk_c99398], edx
cmp eax, edx
jne short loc_7fcebb
mov dword ptr [esi*4 + unk_c98b40], 039h
inc esi
mov dword ptr ds:[unk_c9939c], ebp
mov dword ptr ds:[unk_c9a5ec], esi
loc_7fcebb:
push ebx
push 03Ah
call near ptr _RwD3D9SetRenderState
push ebx
push 03Bh
call near ptr _RwD3D9SetRenderState
add esp, 010h
mov dword ptr ds:[unk_c9a4d8], edi
mov dword ptr ds:[unk_c9a4e0], ebx
mov dword ptr ds:[unk_c9a4e4], ebx
mov dword ptr ds:[unk_c9a4c8], edx
mov dword ptr ds:[unk_c9a4cc], ebp
mov dword ptr ds:[unk_c9a4d0], ebp
mov dword ptr ds:[unk_c9a4d4], ebp
mov dword ptr ds:[unk_c9a4dc], edx
xor esi, esi
mov edi, offset unk_c9a514
mov ebx, offset unk_c98950
jmp short loc_7fcf0e
loc_7fcf0c:
xor edx, edx
loc_7fcf0e:
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0104h]
mov eax, dword ptr ds:[unk_c9bf40]
mov dword ptr [edi - 0Ch], 0
test ah, 2
je short loc_7fcf62
cmp dword ptr [ebx], 2
je short loc_7fcf4d
mov eax, dword ptr ds:[__RwD3DDevice]
push 2
mov dword ptr [ebx], 2
push 6
mov edx, dword ptr [eax]
push esi
push eax
call dword ptr [edx + 0114h]
loc_7fcf4d:
push 2
push 5
push esi
call near ptr _RwD3D9SetSamplerState
add esp, 0Ch
mov dword ptr [edi], 2
jmp short loc_7fcf79
loc_7fcf62:
push ebp
push 6
push esi
call near ptr _RwD3D9SetSamplerState
push ebp
push 5
push esi
call near ptr _RwD3D9SetSamplerState
add esp, 018h
mov dword ptr [edi], ebp
loc_7fcf79:
push 0
push 7
push esi
call near ptr _RwD3D9SetSamplerState
push ebp
push ebp
push esi
call near ptr _RwD3D9SetSamplerState
push ebp
push 2
push esi
call near ptr _RwD3D9SetSamplerState
push 0FF000000h
push 4
push esi
mov dword ptr [edi - 8], ebp
mov dword ptr [edi - 4], ebp
call near ptr _RwD3D9SetSamplerState
push ebp
push 0Ah
push esi
mov dword ptr [edi + 4], 0FF000000h
mov dword ptr [edi + 8], ebp
call near ptr _RwD3D9SetSamplerState
add esp, 03Ch
cmp ebx, offset unk_c98950
je short loc_7fcfd9
push ebp
push ebp
push esi
call near ptr _RwD3D9SetTextureStageState
push ebp
push 4
push esi
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
loc_7fcfd9:
add ebx, 038h
inc esi
add edi, 018h
cmp ebx, offset unk_c98b10
jl near ptr loc_7fcf0c
mov edx, 5
push edx
push 013h
call near ptr _RwD3D9SetRenderState
push 6
push 014h
call near ptr _RwD3D9SetRenderState
push edx
push 019h
mov dword ptr ds:[unk_c9a5c8], edx
mov dword ptr ds:[unk_c9a5cc], 6
call near ptr _RwD3D9SetRenderState
xor esi, esi
mov dword ptr ds:[unk_c9a5d0], edx
push esi
push 018h
mov dword ptr ds:[unk_c9a5d4], ebp
call near ptr _RwD3D9SetRenderState
push esi
push 01Bh
call near ptr _RwD3D9SetRenderState
push esi
push 0Fh
call near ptr _RwD3D9SetRenderState
push esi
push 089h
mov dword ptr ds:[unk_c9a4e8], esi
mov dword ptr ds:[unk_c9a4ec], esi
call near ptr _RwD3D9SetRenderState
push 2
push 016h
call near ptr _RwD3D9SetRenderState
add esp, 040h
mov dword ptr ds:[unk_c9a4f0], 2
push 3
push ebp
push esi
call near ptr _RwD3D9SetTextureStageState
push esi
push 3
push esi
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push esi
call near ptr _RwD3D9SetTextureStageState
push esi
push 6
push esi
call near ptr _RwD3D9SetTextureStageState
push esi
push 091h
call near ptr _RwD3D9SetRenderState
push esi
push 092h
call near ptr _RwD3D9SetRenderState
add esp, 040h
push esi
push 093h
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9bf24]
and eax, ebp
push eax
push 01Ah
call near ptr _RwD3D9SetRenderState
push esi
push 01Dh
call near ptr _RwD3D9SetRenderState
push esi
push 08Eh
call near ptr _RwD3D9SetRenderState
push -1
push 08Bh
call near ptr _RwD3D9SetRenderState
push esi
push 08Fh
call near ptr _RwD3D9SetRenderState
add esp, 030h
pop edi
pop esi
pop ebp
pop ebx
jmp near ptr __rwD3D9RenderStateFlushCache
db 090h,090h,090h,090h,090h
.text ends
end
