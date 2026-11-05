.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeGetPipelineCluster
public loc_8056ab
.text segment byte public use32 'CODE'
_RxPipelineNodeGetPipelineCluster:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
push esi
je short loc_8056ab
mov esi, dword ptr [ecx]
mov edx, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esi + 020h]
cmp edx, edi
pop edi
jae short loc_8056ab
mov esi, dword ptr [ecx + 018h]
mov edx, dword ptr [esi + edx*4]
cmp edx, -1
je short loc_8056ab
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + edx*4]
loc_8056ab:
pop esi
ret
db 090h,090h,090h
.text ends
end
