.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98938:byte
public _RwD3D9GetSamplerState
.text segment byte public use32 'CODE'
_RwD3D9GetSamplerState:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
lea ecx, [eax*8]
sub ecx, eax
lea eax, [edx + ecx*2]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax*4 + unk_c98938]
mov dword ptr [edx], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
