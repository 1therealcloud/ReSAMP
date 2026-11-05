.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
public _sub_70F900
.text segment byte public use32 'CODE'
_sub_70F900:
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
mov edx, dword ptr ds:[TempBufferIndicesStored]
lea eax, [ecx*2 + TempBufferRenderIndexList]
mov ecx, dword ptr [esp + 8]
add edx, ecx
mov dword ptr ds:[TempBufferIndicesStored], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
