.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCurrentD3DDevice:near
extern _Z13RsRwTerminatev:near
extern _ZN5CGame18ShutdownRenderWareEv_0:near
extern _savedGamma:byte
extern unk_c920c8:byte
public _ZN5CGame18ShutdownRenderWareEv
public loc_53d936
public loc_53d93d
.text segment byte public use32 'CODE'
_ZN5CGame18ShutdownRenderWareEv:
call near ptr _ZN5CGame18ShutdownRenderWareEv_0
mov al, byte ptr ds:[unk_c920c8]
test al, al
je short loc_53d93d
call near ptr _RwD3D9GetCurrentD3DDevice
test eax, eax
je short loc_53d936
mov ecx, dword ptr [eax]
push offset _savedGamma
push 1
push 0
push eax
call dword ptr [ecx + 054h]
loc_53d936:
mov byte ptr ds:[unk_c920c8], 0
loc_53d93d:
jmp near ptr _Z13RsRwTerminatev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
