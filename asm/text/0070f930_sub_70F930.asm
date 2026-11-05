.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
public _sub_70F930
.text segment byte public use32 'CODE'
_sub_70F930:
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr [esp + 4]
lea eax, [ecx + ecx*8]
add ecx, edx
lea eax, [eax*4 + TempVertexBuffer]
mov dword ptr ds:[TempBufferVerticesStored], ecx
ret
db 090h,090h,090h
.text ends
end
