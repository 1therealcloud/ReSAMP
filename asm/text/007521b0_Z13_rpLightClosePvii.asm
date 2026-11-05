.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LightTidyDestroyLight:near
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _RwFreeListForAllUsed:near
extern unk_c925d8:byte
extern unk_c925dc:byte
public _Z13_rpLightClosePvii
.text segment byte public use32 'CODE'
_Z13_rpLightClosePvii:
mov eax, dword ptr ds:[unk_c925d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push offset _LightTidyDestroyLight
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListForAllUsed
mov eax, dword ptr ds:[unk_c925d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c925d8]
add esp, 010h
mov dword ptr [ecx + eax*1], 0
mov eax, dword ptr ds:[unk_c925dc]
dec eax
mov dword ptr ds:[unk_c925dc], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
