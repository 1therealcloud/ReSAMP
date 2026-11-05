.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TaskAllocatorPool:byte
extern _vmt_CTaskAllocator_870E30:byte
public _CTaskAllocator_870E30__scalar_destructor
public loc_69daf4
.text segment byte public use32 'CODE'
_CTaskAllocator_870E30__scalar_destructor:
mov eax, ecx
test byte ptr [esp + 4], 1
push edi
mov dword ptr [eax], offset _vmt_CTaskAllocator_870E30
je short loc_69daf4
push esi
mov esi, dword ptr ds:[_TaskAllocatorPool]
mov ecx, dword ptr [esi]
mov edx, eax
sub edx, ecx
mov ecx, dword ptr [esi + 4]
mov edi, esi
sar edx, 5
lea esi, [ecx + edx*1]
or byte ptr [esi], 080h
cmp edx, dword ptr [edi + 0Ch]
pop esi
jge short loc_69daf4
mov dword ptr [edi + 0Ch], edx
loc_69daf4:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
