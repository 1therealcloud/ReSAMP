.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeletePixelShader:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern unk_c9ab8c:byte
extern unk_c9ab90:byte
extern unk_c9ab94:byte
extern unk_c9ab98:byte
extern unk_c9ab9c:byte
extern unk_c9aba0:byte
extern unk_c9aba4:byte
extern unk_c9aba8:byte
public __rpMatFXPipelinesDestroy
public loc_8161ab
public loc_8161c3
public loc_8161db
public loc_8161f3
public loc_81620b
public loc_816223
public loc_81623b
public loc_816253
.text segment byte public use32 'CODE'
__rpMatFXPipelinesDestroy:
mov eax, dword ptr ds:[unk_c9ab8c]
push esi
xor esi, esi
cmp eax, esi
je short loc_8161ab
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr ds:[unk_c9ab8c], esi
loc_8161ab:
mov eax, dword ptr ds:[unk_c9ab90]
cmp eax, esi
je short loc_8161c3
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr ds:[unk_c9ab90], esi
loc_8161c3:
mov eax, dword ptr ds:[unk_c9ab94]
cmp eax, esi
je short loc_8161db
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9ab94], esi
loc_8161db:
mov eax, dword ptr ds:[unk_c9ab98]
cmp eax, esi
je short loc_8161f3
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9ab98], esi
loc_8161f3:
mov eax, dword ptr ds:[unk_c9ab9c]
cmp eax, esi
je short loc_81620b
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9ab9c], esi
loc_81620b:
mov eax, dword ptr ds:[unk_c9aba0]
cmp eax, esi
je short loc_816223
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9aba0], esi
loc_816223:
mov eax, dword ptr ds:[unk_c9aba4]
cmp eax, esi
je short loc_81623b
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9aba4], esi
loc_81623b:
mov eax, dword ptr ds:[unk_c9aba8]
cmp eax, esi
je short loc_816253
push eax
call near ptr _RwD3D9DeletePixelShader
add esp, 4
mov dword ptr ds:[unk_c9aba8], esi
loc_816253:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
