.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern currentPopcycleGroup:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0e3d8:byte
public _sub_6102B0
.text segment byte public use32 'CODE'
_sub_6102B0:
mov eax, dword ptr ds:[unk_c0bc74]
mov ecx, dword ptr ds:[unk_c0bc70]
lea eax, [ecx + eax*2]
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[currentPopcycleGroup]
movzx eax, byte ptr [eax + edx*4 + unk_c0e3d8]
ret
db 090h
.text ends
end
