.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferVerticesStored:byte
public _sub_70F8F0
.text segment byte public use32 'CODE'
_sub_70F8F0:
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], eax
mov dword ptr ds:[TempBufferVerticesStored], eax
ret
db 090h,090h,090h
.text ends
end
