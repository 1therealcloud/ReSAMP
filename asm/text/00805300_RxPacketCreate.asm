.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9bc40:byte
public _RxPacketCreate
.text segment byte public use32 'CODE'
_RxPacketCreate:
mov eax, dword ptr ds:[unk_c9bc40]
mov dword ptr [eax + 010h], 2
mov ecx, dword ptr ds:[unk_c9bc40]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 0Ch], edx
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 010h], ecx
ret
db 090h,090h,090h,090h
.text ends
end
