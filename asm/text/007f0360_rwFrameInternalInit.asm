.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _frameTKList:byte
public _rwFrameInternalInit
.text segment byte public use32 'CODE'
_rwFrameInternalInit:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
push eax
push offset _frameTKList
lea edx, [eax + 090h]
mov byte ptr [eax], cl
mov dword ptr [eax + 094h], edx
mov byte ptr [eax + 1], cl
mov dword ptr [edx], edx
mov edx, 03F800000h
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], cl
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 038h], edx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 048h], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 01Ch], 020003h
mov dword ptr [eax + 078h], edx
mov dword ptr [eax + 064h], edx
mov dword ptr [eax + 050h], edx
mov dword ptr [eax + 060h], ecx
mov dword ptr [eax + 058h], ecx
mov dword ptr [eax + 054h], ecx
mov dword ptr [eax + 074h], ecx
mov dword ptr [eax + 070h], ecx
mov dword ptr [eax + 068h], ecx
mov dword ptr [eax + 088h], ecx
mov dword ptr [eax + 084h], ecx
mov dword ptr [eax + 080h], ecx
mov dword ptr [eax + 05Ch], 020003h
mov dword ptr [eax + 098h], ecx
mov dword ptr [eax + 09Ch], ecx
mov dword ptr [eax + 0A0h], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
