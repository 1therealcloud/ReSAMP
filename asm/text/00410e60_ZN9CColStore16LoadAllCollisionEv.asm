.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN9CColStore11ms_pColPoolE:byte
public _ZN9CColStore16LoadAllCollisionEv
public loc_410e73
public loc_410ea9
.text segment byte public use32 'CODE'
_ZN9CColStore16LoadAllCollisionEv:
push ecx
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
push ebx
push esi
push edi
mov edi, 1
mov ebx, 02Ch
loc_410e73:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_410ea9
mov edx, dword ptr [eax]
add edx, ebx
mov dword ptr [esp + 0Ch], edx
je short loc_410ea9
lea esi, [edi + 061A8h]
push 0
push esi
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 010h
loc_410ea9:
add ebx, 02Ch
inc edi
cmp ebx, 02BD4h
jl short loc_410e73
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
