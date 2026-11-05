.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c991d0:byte
public _RwD3D9GetRenderState
.text segment byte public use32 'CODE'
_RwD3D9GetRenderState:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax*8 + unk_c991d0]
mov dword ptr [edx], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
