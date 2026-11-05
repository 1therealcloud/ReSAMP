.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetSamplerState:near
extern _RwD3D9SetTextureStageState:near
extern __RwD3D9AddressConvTable:byte
extern __RwD3D9BlendConvTable:byte
extern __RwD3D9CmpFuncConvTable:byte
extern __RwD3D9CullModeConvTable:byte
extern __RwD3D9FilterModeConvTable:byte
extern __RwD3D9FogConvTable:byte
extern __RwD3D9ShadeModeConvTable:byte
extern __RwD3D9StencilOpConvTable:byte
extern __RwD3DDevice:byte
extern __rwD3D9RenderStateFlushCache:near
extern unk_884954:byte
extern unk_c980fc:byte
extern unk_c98938:byte
extern unk_c98af8:byte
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
extern unk_c99290:byte
extern unk_c992b0:byte
extern unk_c992b4:byte
extern unk_c992e0:byte
extern unk_c992e4:byte
extern unk_c992e8:byte
extern unk_c992ec:byte
extern unk_c992f0:byte
extern unk_c992f4:byte
extern unk_c992f8:byte
extern unk_c992fc:byte
extern unk_c99300:byte
extern unk_c99304:byte
extern unk_c99370:byte
extern unk_c99374:byte
extern unk_c99378:byte
extern unk_c9937c:byte
extern unk_c99380:byte
extern unk_c99384:byte
extern unk_c99388:byte
extern unk_c9938c:byte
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
public __rwD3D9RenderStateReset
public loc_7fd155
public loc_7fd18e
public loc_7fd193
public loc_7fd222
public loc_7fd257
public loc_7fd2a4
public loc_7fd2b4
public loc_7fd2e3
public loc_7fd2ff
public loc_7fd31f
public loc_7fd353
public loc_7fd387
public loc_7fd3bc
public loc_7fd3f8
public loc_7fd42e
public loc_7fd46f
public loc_7fd47d
public loc_7fd49d
public loc_7fd4d2
public loc_7fd50f
public loc_7fd54b
public loc_7fd588
public loc_7fd5d0
public loc_7fd678
public loc_7fd6ef
public loc_7fd726
public loc_7fd745
public loc_7fd74e
.text segment byte public use32 'CODE'
__rwD3D9RenderStateReset:
sub esp, 0Ch
mov eax, dword ptr ds:[unk_c992f0]
mov ecx, dword ptr ds:[unk_c992f8]
mov edx, dword ptr ds:[unk_c99290]
push ebx
push ebp
or ebp, 0FFFFFFFFh
push edi
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], ecx
mov ecx, 0D2h
mov eax, ebp
mov edi, offset unk_c98e88
rep stosd
xor ebx, ebx
mov dword ptr [esp + 014h], edx
mov dword ptr ds:[unk_c98f10], ebx
mov dword ptr ds:[unk_c990b4], ebx
mov dword ptr ds:[unk_c98f70], ebx
mov dword ptr ds:[unk_c98f74], ebx
mov ecx, offset unk_c991d4
xor eax, eax
loc_7fd155:
mov edx, dword ptr [eax + unk_c98e88]
mov dword ptr [ecx], ebx
mov dword ptr [ecx - 4], edx
add eax, 4
add ecx, 8
cmp eax, 0348h
jb short loc_7fd155
mov ecx, 0108h
mov eax, ebp
mov edi, offset unk_c99860
xor edx, edx
push esi
mov dword ptr ds:[unk_c9a5ec], edx
rep stosd
mov eax, offset unk_c980fc
mov esi, 8
loc_7fd18e:
mov ecx, 021h
loc_7fd193:
mov dword ptr [eax - 4], ebp
mov dword ptr [eax], ebx
add eax, 8
dec ecx
jne short loc_7fd193
dec esi
jne short loc_7fd18e
mov ecx, 070h
mov eax, ebp
mov edi, offset unk_c98938
mov dword ptr ds:[unk_c9a5f0], ebx
rep stosd
mov ecx, 011h
xor eax, eax
mov edi, offset unk_c98af8
mov dword ptr ds:[unk_c9a5fc], eax
rep stosd
mov ecx, dword ptr ds:[unk_c99300]
mov dword ptr ds:[unk_c9a600], eax
mov dword ptr ds:[unk_c9a5d8], eax
mov dword ptr ds:[unk_c9a5dc], eax
mov dword ptr ds:[unk_c9a5e0], eax
mov eax, dword ptr ds:[unk_c9a4fc]
cmp ecx, eax
mov dword ptr ds:[unk_c9a5f4], ebx
mov dword ptr ds:[unk_c9a5f8], ebx
mov ebp, 1
je short loc_7fd222
mov dword ptr ds:[unk_c99300], eax
mov eax, dword ptr ds:[unk_c99304]
cmp eax, ebx
jne short loc_7fd222
mov edx, ebp
mov dword ptr ds:[unk_c99304], ebp
mov dword ptr ds:[unk_c98b40], 026h
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd222:
mov eax, dword ptr ds:[unk_c9a4f4]
mov ecx, dword ptr ds:[unk_c992b0]
cmp ecx, eax
je short loc_7fd257
mov dword ptr ds:[unk_c992b0], eax
mov eax, dword ptr ds:[unk_c992b4]
cmp eax, ebx
jne short loc_7fd257
mov dword ptr [edx*4 + unk_c98b40], 01Ch
inc edx
mov dword ptr ds:[unk_c992b4], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd257:
mov eax, dword ptr ds:[unk_c9bf24]
test ah, 1
je short loc_7fd2b4
test eax, 0100000h
je short loc_7fd2b4
mov eax, dword ptr ds:[unk_c9a4f8]
mov ecx, dword ptr ds:[unk_c992e8]
mov eax, dword ptr [eax*4 + __RwD3D9FogConvTable]
cmp ecx, eax
je short loc_7fd2a4
mov dword ptr ds:[unk_c992e8], eax
mov eax, dword ptr ds:[unk_c992ec]
cmp eax, ebx
jne short loc_7fd2a4
mov dword ptr [edx*4 + unk_c98b40], 023h
inc edx
mov dword ptr ds:[unk_c992ec], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd2a4:
cmp dword ptr ds:[unk_c99630], ebx
je short loc_7fd31f
mov dword ptr ds:[unk_c99630], ebx
jmp short loc_7fd2ff
loc_7fd2b4:
cmp dword ptr ds:[unk_c992e8], ebx
je short loc_7fd2e3
mov eax, dword ptr ds:[unk_c992ec]
mov dword ptr ds:[unk_c992e8], ebx
cmp eax, ebx
jne short loc_7fd2e3
mov dword ptr [edx*4 + unk_c98b40], 023h
inc edx
mov dword ptr ds:[unk_c992ec], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd2e3:
mov ecx, dword ptr ds:[unk_c9a4f8]
mov eax, dword ptr [ecx*4 + __RwD3D9FogConvTable]
mov ecx, dword ptr ds:[unk_c99630]
cmp ecx, eax
je short loc_7fd31f
mov dword ptr ds:[unk_c99630], eax
loc_7fd2ff:
cmp dword ptr ds:[unk_c99634], ebx
jne short loc_7fd31f
mov dword ptr [edx*4 + unk_c98b40], 08Ch
inc edx
mov dword ptr ds:[unk_c99634], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd31f:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_c992f0]
cmp ecx, eax
je short loc_7fd353
mov dword ptr ds:[unk_c992f0], eax
mov eax, dword ptr ds:[unk_c992f4]
cmp eax, ebx
jne short loc_7fd353
mov dword ptr [edx*4 + unk_c98b40], 024h
inc edx
mov dword ptr ds:[unk_c992f4], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd353:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[unk_c992f8]
cmp ecx, eax
je short loc_7fd387
mov dword ptr ds:[unk_c992f8], eax
mov eax, dword ptr ds:[unk_c992fc]
cmp eax, ebx
jne short loc_7fd387
mov dword ptr [edx*4 + unk_c98b40], 025h
inc edx
mov dword ptr ds:[unk_c992fc], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd387:
mov eax, dword ptr ds:[unk_c9a500]
mov ecx, dword ptr ds:[unk_c992e0]
cmp ecx, eax
je short loc_7fd3bc
mov dword ptr ds:[unk_c992e0], eax
mov eax, dword ptr ds:[unk_c992e4]
cmp eax, ebx
jne short loc_7fd3bc
mov dword ptr [edx*4 + unk_c98b40], 022h
inc edx
mov dword ptr ds:[unk_c992e4], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd3bc:
mov eax, dword ptr ds:[unk_c9a504]
mov ecx, dword ptr ds:[unk_c99218]
mov eax, dword ptr [eax*4 + __RwD3D9ShadeModeConvTable]
cmp ecx, eax
je short loc_7fd3f8
mov dword ptr ds:[unk_c99218], eax
mov eax, dword ptr ds:[unk_c9921c]
cmp eax, ebx
jne short loc_7fd3f8
mov dword ptr [edx*4 + unk_c98b40], 9
inc edx
mov dword ptr ds:[unk_c9921c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd3f8:
mov eax, dword ptr ds:[unk_c9a4c0]
mov ecx, dword ptr ds:[unk_c99240]
cmp ecx, eax
je short loc_7fd42e
mov ecx, dword ptr ds:[unk_c99244]
mov dword ptr ds:[unk_c99240], eax
cmp ecx, ebx
jne short loc_7fd42e
mov dword ptr [edx*4 + unk_c98b40], 0Eh
inc edx
mov dword ptr ds:[unk_c99244], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd42e:
cmp dword ptr ds:[unk_c9a4c4], ebx
je near ptr loc_7fd6ef
mov ecx, dword ptr ds:[unk_c99288]
mov eax, 4
cmp ecx, eax
je short loc_7fd46f
mov dword ptr ds:[unk_c99288], eax
mov eax, dword ptr ds:[unk_c9928c]
cmp eax, ebx
jne short loc_7fd46f
mov dword ptr [edx*4 + unk_c98b40], 017h
inc edx
mov dword ptr ds:[unk_c9928c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd46f:
cmp dword ptr ds:[unk_c99208], ebp
je short loc_7fd49d
mov dword ptr ds:[unk_c99208], ebp
loc_7fd47d:
cmp dword ptr ds:[unk_c9920c], ebx
jne short loc_7fd49d
mov dword ptr [edx*4 + unk_c98b40], 7
inc edx
mov dword ptr ds:[unk_c9920c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd49d:
mov eax, dword ptr ds:[unk_c9a4c8]
mov ecx, dword ptr ds:[unk_c99370]
cmp ecx, eax
je short loc_7fd4d2
mov dword ptr ds:[unk_c99370], eax
mov eax, dword ptr ds:[unk_c99374]
cmp eax, ebx
jne short loc_7fd4d2
mov dword ptr [edx*4 + unk_c98b40], 034h
inc edx
mov dword ptr ds:[unk_c99374], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd4d2:
mov ecx, dword ptr ds:[unk_c9a4cc]
mov eax, dword ptr [ecx*4 + __RwD3D9StencilOpConvTable]
mov ecx, dword ptr ds:[unk_c99378]
cmp ecx, eax
je short loc_7fd50f
mov dword ptr ds:[unk_c99378], eax
mov eax, dword ptr ds:[unk_c9937c]
cmp eax, ebx
jne short loc_7fd50f
mov dword ptr [edx*4 + unk_c98b40], 035h
inc edx
mov dword ptr ds:[unk_c9937c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd50f:
mov eax, dword ptr ds:[unk_c9a4d0]
mov ecx, dword ptr ds:[unk_c99380]
mov eax, dword ptr [eax*4 + __RwD3D9StencilOpConvTable]
cmp ecx, eax
je short loc_7fd54b
mov dword ptr ds:[unk_c99380], eax
mov eax, dword ptr ds:[unk_c99384]
cmp eax, ebx
jne short loc_7fd54b
mov dword ptr [edx*4 + unk_c98b40], 036h
inc edx
mov dword ptr ds:[unk_c99384], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd54b:
mov ecx, dword ptr ds:[unk_c9a4d4]
mov eax, dword ptr [ecx*4 + __RwD3D9StencilOpConvTable]
mov ecx, dword ptr ds:[unk_c99388]
cmp ecx, eax
je short loc_7fd588
mov dword ptr ds:[unk_c99388], eax
mov eax, dword ptr ds:[unk_c9938c]
cmp eax, ebx
jne short loc_7fd588
mov dword ptr [edx*4 + unk_c98b40], 037h
inc edx
mov dword ptr ds:[unk_c9938c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd588:
mov edx, dword ptr ds:[unk_c9a4d8]
mov eax, dword ptr [edx*4 + __RwD3D9CmpFuncConvTable]
push eax
push 038h
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr ds:[unk_c9a4dc]
push ecx
push 039h
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr ds:[unk_c9a4e0]
push edx
push 03Ah
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9a4e4]
push eax
push 03Bh
call near ptr _RwD3D9SetRenderState
add esp, 020h
xor edi, edi
mov esi, offset unk_c9a514
loc_7fd5d0:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push edi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0104h]
mov edx, dword ptr [esi]
mov dword ptr [esi - 0Ch], ebx
mov eax, dword ptr [edx*8 + __RwD3D9FilterModeConvTable]
push eax
push 6
push edi
call near ptr _RwD3D9SetSamplerState
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx*8 + __RwD3D9FilterModeConvTable]
push edx
push 5
push edi
call near ptr _RwD3D9SetSamplerState
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax*8 + unk_884954]
push ecx
push 7
push edi
call near ptr _RwD3D9SetSamplerState
mov edx, dword ptr [esi - 8]
mov eax, dword ptr [edx*4 + __RwD3D9AddressConvTable]
push eax
push ebp
push edi
call near ptr _RwD3D9SetSamplerState
mov ecx, dword ptr [esi - 4]
mov edx, dword ptr [ecx*4 + __RwD3D9AddressConvTable]
push edx
push 2
push edi
call near ptr _RwD3D9SetSamplerState
mov eax, dword ptr [esi + 4]
push eax
push 4
push edi
call near ptr _RwD3D9SetSamplerState
mov ecx, dword ptr [esi + 8]
add esp, 048h
push ecx
push 0Ah
push edi
call near ptr _RwD3D9SetSamplerState
add esp, 0Ch
cmp esi, offset unk_c9a514
je short loc_7fd678
push ebp
push ebp
push edi
call near ptr _RwD3D9SetTextureStageState
push ebp
push 4
push edi
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
loc_7fd678:
add esi, 018h
inc edi
cmp esi, offset unk_c9a5d4
jl near ptr loc_7fd5d0
mov edx, dword ptr ds:[unk_c9a5c8]
mov eax, dword ptr [edx*4 + __RwD3D9BlendConvTable]
push eax
push 013h
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr ds:[unk_c9a5cc]
mov edx, dword ptr [ecx*4 + __RwD3D9BlendConvTable]
push edx
push 014h
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9a5d0]
mov ecx, dword ptr [eax*4 + __RwD3D9CmpFuncConvTable]
push ecx
push 019h
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr [esp + 030h]
push edx
push 018h
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9a4e8]
add esp, 020h
cmp eax, ebx
pop esi
je short loc_7fd745
push ebp
push 01Bh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9a5d4]
push eax
jmp short loc_7fd74e
loc_7fd6ef:
mov esi, dword ptr ds:[unk_c99288]
mov ecx, 8
cmp esi, ecx
je short loc_7fd726
mov dword ptr ds:[unk_c99288], ecx
mov ecx, dword ptr ds:[unk_c9928c]
cmp ecx, ebx
jne short loc_7fd726
mov dword ptr [edx*4 + unk_c98b40], 017h
inc edx
mov dword ptr ds:[unk_c9928c], ebp
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fd726:
cmp eax, ebx
jne near ptr loc_7fd46f
cmp dword ptr ds:[unk_c99208], ebx
je near ptr loc_7fd49d
mov dword ptr ds:[unk_c99208], ebx
jmp near ptr loc_7fd47d
loc_7fd745:
push ebx
push 01Bh
call near ptr _RwD3D9SetRenderState
push ebx
loc_7fd74e:
push 0Fh
call near ptr _RwD3D9SetRenderState
add esp, 010h
mov dword ptr ds:[unk_c9a4ec], ebx
push ebx
push 089h
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr ds:[unk_c9a4f0]
mov edx, dword ptr [ecx*4 + __RwD3D9CullModeConvTable]
push edx
push 016h
call near ptr _RwD3D9SetRenderState
push 3
push ebp
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 3
push ebx
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 6
push ebx
call near ptr _RwD3D9SetTextureStageState
add esp, 040h
push ebx
push 091h
call near ptr _RwD3D9SetRenderState
push ebx
push 092h
call near ptr _RwD3D9SetRenderState
push ebx
push 093h
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr ds:[unk_c9bf24]
and eax, ebp
push eax
push 01Ah
call near ptr _RwD3D9SetRenderState
push ebx
push 01Dh
call near ptr _RwD3D9SetRenderState
push ebx
push 08Eh
call near ptr _RwD3D9SetRenderState
push -1
push 08Bh
call near ptr _RwD3D9SetRenderState
push ebx
push 08Fh
call near ptr _RwD3D9SetRenderState
add esp, 040h
pop edi
pop ebp
pop ebx
add esp, 0Ch
jmp near ptr __rwD3D9RenderStateFlushCache
db 090h,090h
.text ends
end
