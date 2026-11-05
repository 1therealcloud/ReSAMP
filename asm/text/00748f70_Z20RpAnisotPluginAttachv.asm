.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureRegisterPlugin:near
extern _RwTextureRegisterPluginStream:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern __rwD3D9SetTextureAnisotropyOffset:near
extern _anisotClose:near
extern _anisotConstruct:near
extern _anisotCopy:near
extern _anisotDestruct:near
extern _anisotGetSize:near
extern _anisotOpen:near
extern _anisotRead:near
extern _anisotTextureOffset:byte
extern _anisotTextureStreamOffset:byte
extern _anisotWrite:near
public _Z20RpAnisotPluginAttachv
public loc_748f90
public loc_748fba
public loc_748fe2
.text segment byte public use32 'CODE'
_Z20RpAnisotPluginAttachv:
push offset _anisotClose
push offset _anisotOpen
push 0127h
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
test eax, eax
jge short loc_748f90
xor eax, eax
ret
loc_748f90:
push offset _anisotCopy
push offset _anisotDestruct
push offset _anisotConstruct
push 0127h
push 1
call near ptr _RwTextureRegisterPlugin
add esp, 014h
mov dword ptr ds:[_anisotTextureOffset], eax
test eax, eax
jge short loc_748fba
xor eax, eax
ret
loc_748fba:
push offset _anisotGetSize
push offset _anisotWrite
push offset _anisotRead
push 0127h
call near ptr _RwTextureRegisterPluginStream
add esp, 010h
mov dword ptr ds:[_anisotTextureStreamOffset], eax
test eax, eax
jge short loc_748fe2
xor eax, eax
ret
loc_748fe2:
mov eax, dword ptr ds:[_anisotTextureOffset]
push eax
call near ptr __rwD3D9SetTextureAnisotropyOffset
add esp, 4
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
