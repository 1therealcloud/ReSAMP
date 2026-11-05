.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E90__destructor:near
extern _TaskAllocatorPool:byte
public _CTaskAllocator_870E90__scalar_destructor
public loc_69da75
public loc_69da77
.text segment byte public use32 'CODE'
_CTaskAllocator_870E90__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CTaskAllocator_870E90__destructor
test byte ptr [esp + 8], 1
mov eax, esi
je short loc_69da77
mov ecx, dword ptr ds:[_TaskAllocatorPool]
push ebx
sub eax, dword ptr [ecx]
mov edx, ecx
mov ecx, dword ptr [ecx + 4]
sar eax, 5
mov bl, byte ptr [ecx + eax*1]
add ecx, eax
or bl, 080h
mov byte ptr [ecx], bl
cmp eax, dword ptr [edx + 0Ch]
pop ebx
jge short loc_69da75
mov dword ptr [edx + 0Ch], eax
loc_69da75:
mov eax, esi
loc_69da77:
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
