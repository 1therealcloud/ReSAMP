.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern __RwD3D9AddressConvTable:byte
extern __RwD3D9BlendConvTable:byte
extern __RwD3D9CmpFuncConvTable:byte
extern __RwD3D9FogConvTable:byte
extern __RwD3DDevice:byte
extern __rwD3D9RWSetRasterStage:near
extern __rwD3D9RenderStateStencilEnable:near
extern __rwD3D9RenderStateStencilFail:near
extern __rwD3D9RenderStateStencilFunction:near
extern __rwD3D9RenderStateStencilFunctionMask:near
extern __rwD3D9RenderStateStencilFunctionRef:near
extern __rwD3D9RenderStateStencilFunctionWriteMask:near
extern __rwD3D9RenderStateStencilPass:near
extern __rwD3D9RenderStateStencilZFail:near
extern __rwD3D9RenderStateTextureFilter:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern _rwD3D9RenderStateBorderColor:near
extern _rwD3D9RenderStateCullMode:near
extern _rwD3D9RenderStateShadeMode:near
extern _rwD3D9RenderStateZTestEnable:near
extern _rwD3D9RenderStateZWriteEnable:near
extern unk_c9893c:byte
extern unk_c98940:byte
extern unk_c98b40:byte
extern unk_c99268:byte
extern unk_c9926c:byte
extern unk_c99270:byte
extern unk_c99274:byte
extern unk_c99298:byte
extern unk_c9929c:byte
extern unk_c992a8:byte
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
extern unk_c99630:byte
extern unk_c99634:byte
extern unk_c9a4f4:byte
extern unk_c9a4f8:byte
extern unk_c9a4fc:byte
extern unk_c9a500:byte
extern unk_c9a50c:byte
extern unk_c9a510:byte
extern unk_c9a5c8:byte
extern unk_c9a5cc:byte
extern unk_c9a5d0:byte
extern unk_c9a5d4:byte
extern unk_c9a5ec:byte
extern unk_c9bcc0:byte
extern unk_c9bf24:byte
public __rwD3D9RWSetRenderState
public loc_7fe43b
public loc_7fe488
public loc_7fe493
public loc_7fe4c2
public loc_7fe4c8
public loc_7fe4cd
public loc_7fe50a
public loc_7fe510
public loc_7fe515
public loc_7fe56e
public loc_7fe57e
public loc_7fe5b3
public loc_7fe5b8
public loc_7fe5c5
public loc_7fe5e4
public loc_7fe5ec
public loc_7fe5f1
public loc_7fe646
public loc_7fe67b
public loc_7fe680
public loc_7fe6cf
public loc_7fe6d9
public loc_7fe6de
public loc_7fe715
public loc_7fe742
public loc_7fe748
public loc_7fe77e
public loc_7fe783
public loc_7fe7c1
public loc_7fe7d1
public loc_7fe7e2
public loc_7fe7f2
public loc_7fe802
public loc_7fe846
public loc_7fe84c
public loc_7fe851
public loc_7fe894
public loc_7fe89a
public loc_7fe89f
public loc_7fe8af
public loc_7fe8bf
public loc_7fe8cf
public loc_7fe8dd
public loc_7fe8ed
public loc_7fe8fd
public loc_7fe90d
public loc_7fe91d
public loc_7fe92d
public loc_7fe93d
public loc_7fe94d
public loc_7fe95d
public loc_7fe96d
public loc_7fe9a7
public loc_7fe9d9
public loc_7fe9de
public loc_7fe9ed
public loc_7fe9f2
public loc_7fe9f8
.text segment byte public use32 'CODE'
__rwD3D9RWSetRenderState:
mov ecx, dword ptr [esp + 4]
push ebx
xor ebx, ebx
xor eax, eax
dec ecx
push edi
cmp ecx, 01Dh
db 0Fh,087h,0BEh,05h,00h,00h ; ja 0x7fe9f2
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7fe9f8]
dd offset loc_7fe9f8
loc_7fe43b:
mov eax, dword ptr [esp + 010h]
mov edi, 1
cmp eax, ebx
mov eax, dword ptr ds:[unk_c9a4f4]
je short loc_7fe493
cmp eax, ebx
jne short loc_7fe4c8
test dword ptr ds:[unk_c9bf24], 0180h
je short loc_7fe4c8
mov eax, dword ptr ds:[unk_c992b4]
mov dword ptr ds:[unk_c992b0], edi
cmp eax, ebx
jne short loc_7fe488
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992b4], edi
mov dword ptr [eax*4 + unk_c98b40], 01Ch
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe488:
mov dword ptr ds:[unk_c9a4f4], edi
mov eax, edi
pop edi
pop ebx
ret
loc_7fe493:
cmp eax, ebx
je short loc_7fe4c8
mov eax, dword ptr ds:[unk_c992b4]
mov dword ptr ds:[unk_c992b0], ebx
cmp eax, ebx
jne short loc_7fe4c2
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992b4], edi
mov dword ptr [eax*4 + unk_c98b40], 01Ch
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe4c2:
mov dword ptr ds:[unk_c9a4f4], ebx
loc_7fe4c8:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe4cd:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_c9a500]
cmp ecx, eax
mov edi, 1
je short loc_7fe510
mov eax, dword ptr ds:[unk_c992e4]
mov dword ptr ds:[unk_c992e0], ecx
cmp eax, ebx
jne short loc_7fe50a
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992e4], edi
mov dword ptr [eax*4 + unk_c98b40], 022h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe50a:
mov dword ptr ds:[unk_c9a500], ecx
loc_7fe510:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe515:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_c9a4f8]
cmp ecx, eax
mov edi, 1
je near ptr loc_7fe5ec
mov eax, dword ptr ds:[unk_c9bf24]
test ah, 1
je short loc_7fe57e
test eax, 0100000h
je short loc_7fe57e
mov eax, dword ptr ds:[unk_c992ec]
mov edx, dword ptr [ecx*4 + __RwD3D9FogConvTable]
cmp eax, ebx
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992e8], edx
jne short loc_7fe56e
mov dword ptr [eax*4 + unk_c98b40], 023h
inc eax
mov dword ptr ds:[unk_c992ec], edi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe56e:
cmp dword ptr ds:[unk_c99630], ebx
je short loc_7fe5e4
mov dword ptr ds:[unk_c99630], ebx
jmp short loc_7fe5c5
loc_7fe57e:
cmp dword ptr ds:[unk_c992e8], ebx
je short loc_7fe5b3
mov eax, dword ptr ds:[unk_c992ec]
mov dword ptr ds:[unk_c992e8], ebx
cmp eax, ebx
jne short loc_7fe5b3
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ec], edi
mov dword ptr [eax*4 + unk_c98b40], 023h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
jmp short loc_7fe5b8
loc_7fe5b3:
mov eax, dword ptr ds:[unk_c9a5ec]
loc_7fe5b8:
mov edx, dword ptr [ecx*4 + __RwD3D9FogConvTable]
mov dword ptr ds:[unk_c99630], edx
loc_7fe5c5:
cmp dword ptr ds:[unk_c99634], ebx
jne short loc_7fe5e4
mov dword ptr [eax*4 + unk_c98b40], 08Ch
inc eax
mov dword ptr ds:[unk_c99634], edi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe5e4:
mov dword ptr ds:[unk_c9a4f8], ecx
jmp short loc_7fe5f1
loc_7fe5ec:
mov eax, dword ptr ds:[unk_c9a5ec]
loc_7fe5f1:
cmp ecx, edi
jne near ptr loc_7fe67b
mov ecx, dword ptr ds:[unk_c9bcc0]
mov edx, dword ptr [ecx + 088h]
mov ecx, dword ptr [ecx + 084h]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov ecx, edx
mov edx, dword ptr ds:[unk_c992f0]
cmp edx, ecx
je short loc_7fe646
mov dword ptr ds:[unk_c992f0], ecx
mov ecx, dword ptr ds:[unk_c992f4]
cmp ecx, ebx
jne short loc_7fe646
mov dword ptr [eax*4 + unk_c98b40], 024h
inc eax
mov dword ptr ds:[unk_c992f4], edi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe646:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[unk_c992f8]
cmp edx, ecx
je short loc_7fe67b
mov dword ptr ds:[unk_c992f8], ecx
mov ecx, dword ptr ds:[unk_c992fc]
cmp ecx, ebx
jne short loc_7fe67b
mov dword ptr [eax*4 + unk_c98b40], 025h
inc eax
mov dword ptr ds:[unk_c992fc], edi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe67b:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe680:
mov edx, dword ptr [esp + 010h]
mov edi, 1
mov eax, dword ptr [edx]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_c9a4fc]
fnstsw ax
test ah, 044h
jnp short loc_7fe6d9
mov eax, dword ptr ds:[unk_c99304]
mov ecx, dword ptr [esp + 010h]
cmp eax, ebx
mov dword ptr ds:[unk_c99300], ecx
jne short loc_7fe6cf
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99304], edi
mov dword ptr [eax*4 + unk_c98b40], 026h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe6cf:
mov edx, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c9a4fc], edx
loc_7fe6d9:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe6de:
mov eax, dword ptr ds:[unk_c9a50c]
push esi
mov esi, dword ptr [esp + 014h]
mov edi, 1
cmp esi, eax
je short loc_7fe715
mov eax, dword ptr [esi*4 + __RwD3D9AddressConvTable]
mov ecx, dword ptr ds:[__RwD3DDevice]
push eax
mov dword ptr ds:[unk_c9a50c], esi
mov dword ptr ds:[unk_c9893c], eax
mov edx, dword ptr [ecx]
push edi
push ebx
push ecx
call dword ptr [edx + 0114h]
loc_7fe715:
cmp esi, dword ptr ds:[unk_c9a510]
je short loc_7fe742
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a510], esi
mov esi, dword ptr [esi*4 + __RwD3D9AddressConvTable]
push esi
mov dword ptr ds:[unk_c98940], esi
mov ecx, dword ptr [eax]
push 2
push ebx
push eax
call dword ptr [ecx + 0114h]
loc_7fe742:
mov eax, edi
pop esi
pop edi
pop ebx
ret
loc_7fe748:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_c9a50c]
cmp eax, ecx
mov edi, 1
je short loc_7fe77e
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a50c], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
push eax
mov dword ptr ds:[unk_c9893c], eax
mov edx, dword ptr [ecx]
push edi
push ebx
push ecx
call dword ptr [edx + 0114h]
loc_7fe77e:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe783:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_c9a510]
cmp eax, ecx
je near ptr loc_7fe9ed
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a510], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
push eax
mov dword ptr ds:[unk_c98940], eax
mov edx, dword ptr [ecx]
push 2
push ebx
push ecx
call dword ptr [edx + 0114h]
pop edi
mov eax, 1
pop ebx
ret
loc_7fe7c1:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr __rwD3D9RenderStateTextureFilter
add esp, 4
pop edi
pop ebx
ret
loc_7fe7d1:
mov ecx, dword ptr [esp + 010h]
push ebx
push ecx
call near ptr __rwD3D9RWSetRasterStage
add esp, 8
pop edi
pop ebx
ret
loc_7fe7e2:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _rwD3D9RenderStateZWriteEnable
add esp, 4
pop edi
pop ebx
ret
loc_7fe7f2:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _rwD3D9RenderStateZTestEnable
add esp, 4
pop edi
pop ebx
ret
loc_7fe802:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_c9a5c8]
cmp ecx, eax
mov edi, 1
je short loc_7fe84c
mov eax, dword ptr ds:[unk_c9926c]
mov edx, dword ptr [ecx*4 + __RwD3D9BlendConvTable]
cmp eax, ebx
mov dword ptr ds:[unk_c99268], edx
jne short loc_7fe846
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9926c], edi
mov dword ptr [eax*4 + unk_c98b40], 013h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe846:
mov dword ptr ds:[unk_c9a5c8], ecx
loc_7fe84c:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe851:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_c9a5cc]
cmp ecx, eax
mov edi, 1
je short loc_7fe89a
mov eax, dword ptr [ecx*4 + __RwD3D9BlendConvTable]
mov dword ptr ds:[unk_c99270], eax
mov eax, dword ptr ds:[unk_c99274]
cmp eax, ebx
jne short loc_7fe894
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99274], edi
mov dword ptr [eax*4 + unk_c98b40], 014h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe894:
mov dword ptr ds:[unk_c9a5cc], ecx
loc_7fe89a:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe89f:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _rwD3D9RenderStateShadeMode
add esp, 4
pop edi
pop ebx
ret
loc_7fe8af:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
pop edi
pop ebx
ret
loc_7fe8bf:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _rwD3D9RenderStateBorderColor
add esp, 4
pop edi
pop ebx
ret
loc_7fe8cf:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
cmp ecx, ebx
pop edi
setne al
pop ebx
ret
loc_7fe8dd:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _rwD3D9RenderStateCullMode
add esp, 4
pop edi
pop ebx
ret
loc_7fe8ed:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr __rwD3D9RenderStateStencilEnable
add esp, 4
pop edi
pop ebx
ret
loc_7fe8fd:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr __rwD3D9RenderStateStencilFail
add esp, 4
pop edi
pop ebx
ret
loc_7fe90d:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr __rwD3D9RenderStateStencilZFail
add esp, 4
pop edi
pop ebx
ret
loc_7fe91d:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr __rwD3D9RenderStateStencilPass
add esp, 4
pop edi
pop ebx
ret
loc_7fe92d:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr __rwD3D9RenderStateStencilFunction
add esp, 4
pop edi
pop ebx
ret
loc_7fe93d:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr __rwD3D9RenderStateStencilFunctionRef
add esp, 4
pop edi
pop ebx
ret
loc_7fe94d:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr __rwD3D9RenderStateStencilFunctionMask
add esp, 4
pop edi
pop ebx
ret
loc_7fe95d:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr __rwD3D9RenderStateStencilFunctionWriteMask
add esp, 4
pop edi
pop ebx
ret
loc_7fe96d:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_c9a5d0]
cmp edx, eax
mov edi, 1
je short loc_7fe9d9
mov ecx, dword ptr ds:[unk_c992a8]
xor eax, eax
cmp edx, 8
mov dword ptr ds:[unk_c9a5d0], edx
setne al
cmp ecx, ebx
mov dword ptr ds:[unk_c9a5d4], eax
je short loc_7fe9a7
push eax
push 0Fh
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_7fe9a7:
mov eax, dword ptr ds:[unk_c9929c]
mov ecx, dword ptr [edx*4 + __RwD3D9CmpFuncConvTable]
cmp eax, ebx
mov dword ptr ds:[unk_c99298], ecx
jne short loc_7fe9d9
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9929c], edi
mov dword ptr [eax*4 + unk_c98b40], 019h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe9d9:
mov eax, edi
pop edi
pop ebx
ret
loc_7fe9de:
mov edx, dword ptr [esp + 010h]
push edx
push 018h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_7fe9ed:
mov eax, 1
loc_7fe9f2:
pop edi
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7fe9f8:
dd offset loc_7fe7d1
dd offset loc_7fe6de
dd offset loc_7fe748
dd offset loc_7fe783
dd offset loc_7fe8cf
dd offset loc_7fe7f2
dd offset loc_7fe89f
dd offset loc_7fe7e2
dd offset loc_7fe7c1
dd offset loc_7fe802
dd offset loc_7fe851
dd offset loc_7fe8af
dd offset loc_7fe8bf
dd offset loc_7fe43b
dd offset loc_7fe4cd
dd offset loc_7fe515
dd offset loc_7fe680
dd offset loc_7fe9f2
dd offset loc_7fe9f2
dd offset loc_7fe8dd
dd offset loc_7fe8ed
dd offset loc_7fe8fd
dd offset loc_7fe90d
dd offset loc_7fe91d
dd offset loc_7fe92d
dd offset loc_7fe93d
dd offset loc_7fe94d
dd offset loc_7fe95d
dd offset loc_7fe96d
dd offset loc_7fe9de
.text ends
end
