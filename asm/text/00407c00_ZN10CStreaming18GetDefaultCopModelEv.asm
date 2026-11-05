.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _copModelByTown:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming18GetDefaultCopModelEv
public loc_407c20
public loc_407c3c
public loc_407c3e
.text segment byte public use32 'CODE'
_ZN10CStreaming18GetDefaultCopModelEv:
mov eax, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
mov eax, dword ptr [eax*4 + _copModelByTown]
lea ecx, [eax + eax*4]
push ebx
mov bl, byte ptr [ecx*4 + unk_8e4cd0]
mov dl, 1
cmp bl, dl
je short loc_407c3c
xor ecx, ecx
nop
loc_407c20:
mov eax, dword ptr [ecx*4 + _copModelByTown]
lea eax, [eax + eax*4]
cmp byte ptr [eax*4 + unk_8e4cd0], dl
je short loc_407c3e
inc ecx
cmp ecx, 4
jl short loc_407c20
or eax, 0FFFFFFFFh
loc_407c3c:
pop ebx
ret
loc_407c3e:
mov eax, dword ptr [ecx*4 + _copModelByTown]
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
