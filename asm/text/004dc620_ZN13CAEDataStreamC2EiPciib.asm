.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV13CAEDataStream:byte
public _ZN13CAEDataStreamC2EiPciib
.text segment byte public use32 'CODE'
_ZN13CAEDataStreamC2EiPciib:
mov edx, dword ptr [esp + 0Ch]
mov eax, ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 8], ecx
xor ecx, ecx
mov byte ptr [eax + 0Ch], cl
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 018h], ecx
mov cl, byte ptr [esp + 014h]
mov dword ptr [eax], offset _ZTV13CAEDataStream
mov dword ptr [eax + 01Ch], edx
mov byte ptr [eax + 020h], cl
mov dword ptr [eax + 024h], 1
ret 014h
db 090h,090h,090h
.text ends
end
