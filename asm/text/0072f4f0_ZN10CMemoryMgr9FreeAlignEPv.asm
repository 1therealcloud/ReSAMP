.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public _ZN10CMemoryMgr9FreeAlignEPv
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr9FreeAlignEPv:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax - 4]
mov dword ptr [esp + 4], ecx
jmp near ptr _free
.text ends
end
