.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern currentPopcycleGroup:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
public _sub_6103F0
.text segment byte public use32 'CODE'
_sub_6103F0:
mov ecx, dword ptr ds:[unk_c0bc70]
mov eax, dword ptr ds:[unk_c0bc74]
lea eax, [ecx + eax*2]
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[currentPopcycleGroup]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 4]
lea ecx, [eax + eax*8]
movzx eax, byte ptr [edx + ecx*2 + unk_c0bc78]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
