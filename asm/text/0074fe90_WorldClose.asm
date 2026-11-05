.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern __rpWorldPipelineClose:near
extern unk_c9254c:byte
extern unk_c92550:byte
public _WorldClose
public loc_74febd
.text segment byte public use32 'CODE'
_WorldClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_74febd
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9254c]
add esp, 4
mov dword ptr [eax + edx*1], 0
loc_74febd:
call near ptr __rpWorldPipelineClose
mov eax, dword ptr ds:[unk_c92550]
dec eax
mov dword ptr ds:[unk_c92550], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
