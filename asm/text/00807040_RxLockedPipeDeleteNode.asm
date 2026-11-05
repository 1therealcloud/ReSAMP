.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PipelineNodeDestroy:near
public _RxLockedPipeDeleteNode
public loc_807069
.text segment byte public use32 'CODE'
_RxLockedPipeDeleteNode:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_807069
cmp dword ptr [esi], 0
je short loc_807069
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_807069
cmp dword ptr [eax], 0
je short loc_807069
push esi
push eax
call near ptr _PipelineNodeDestroy
add esp, 8
mov eax, esi
pop esi
ret
loc_807069:
xor eax, eax
pop esi
ret
db 090h,090h,090h
.text ends
end
