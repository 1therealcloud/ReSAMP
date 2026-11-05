.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryDestroy:near
extern _RwEngineInstance:byte
public _GeometryArrayDestroy
public loc_74ae5f
public loc_74ae75
public loc_74ae91
.text segment byte public use32 'CODE'
_GeometryArrayDestroy:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
mov eax, dword ptr [esi + 4]
test eax, eax
jle short loc_74ae75
loc_74ae5f:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esi + 4]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74ae5f
loc_74ae75:
mov eax, dword ptr [esi]
test eax, eax
je short loc_74ae91
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esi], 0
loc_74ae91:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
