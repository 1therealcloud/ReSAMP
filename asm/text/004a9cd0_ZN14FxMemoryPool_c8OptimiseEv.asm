.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr7ReallocEPvj:near
public _ZN14FxMemoryPool_c8OptimiseEv
.text segment byte public use32 'CODE'
_ZN14FxMemoryPool_c8OptimiseEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
push 0
push eax
push ecx
call near ptr _ZN10CMemoryMgr7ReallocEPvj
mov edx, dword ptr [esi + 8]
add esp, 0Ch
mov dword ptr [esi], eax
mov dword ptr [esi + 4], edx
pop esi
ret
db 090h,090h
.text ends
end
