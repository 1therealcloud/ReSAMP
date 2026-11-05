.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c97960:byte
extern unk_c97964:byte
public __rwCameraClose
public loc_7ee0dd
.text segment byte public use32 'CODE'
__rwCameraClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97960]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_7ee0dd
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97960]
add esp, 4
mov dword ptr [eax + edx*1], 0
loc_7ee0dd:
mov eax, dword ptr ds:[unk_c97964]
dec eax
mov dword ptr ds:[unk_c97964], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h
.text ends
end
