.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeFindOutputByIndex
public loc_805d8f
.text segment byte public use32 'CODE'
_RxPipelineNodeFindOutputByIndex:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_805d8f
cmp dword ptr [eax], 0
je short loc_805d8f
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [eax + 4]
cmp ecx, edx
jae short loc_805d8f
mov eax, dword ptr [eax + 8]
lea eax, [eax + ecx*4]
ret
loc_805d8f:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
