.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeFindInput
public loc_805dad
public loc_805daf
.text segment byte public use32 'CODE'
_RxPipelineNodeFindInput:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_805dad
cmp dword ptr [eax], 0
jne short loc_805daf
loc_805dad:
xor eax, eax
loc_805daf:
ret
.text ends
end
