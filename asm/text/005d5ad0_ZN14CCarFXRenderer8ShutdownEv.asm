.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN14CCarFXRenderer16ms_aDirtTexturesE:byte
extern _ZN24CCustomCarEnvMapPipeline11DestroyPipeEv:near
extern unk_c02c10:byte
public _ZN14CCarFXRenderer8ShutdownEv
public loc_5d5ad6
public loc_5d5aeb
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer8ShutdownEv:
push esi
mov esi, offset _ZN14CCarFXRenderer16ms_aDirtTexturesE
loc_5d5ad6:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5d5aeb
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_5d5aeb:
add esi, 4
cmp esi, offset unk_c02c10
jl short loc_5d5ad6
pop esi
jmp near ptr _ZN24CCustomCarEnvMapPipeline11DestroyPipeEv
db 090h,090h,090h,090h
.text ends
end
