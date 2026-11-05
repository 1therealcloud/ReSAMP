.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_86C80C__destructor:near
extern _TaskAllocatorPool__release:near
public _CTaskAllocator_86C80C__scalar_destructor
public loc_5f6918
.text segment byte public use32 'CODE'
_CTaskAllocator_86C80C__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CTaskAllocator_86C80C__destructor
test byte ptr [esp + 8], 1
je short loc_5f6918
push esi
call near ptr _TaskAllocatorPool__release
add esp, 4
loc_5f6918:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
