.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public _Z14RwMatrixCreatev
public loc_7f2aa2
.text segment byte public use32 'CODE'
_Z14RwMatrixCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
push 03000Dh
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
xor ecx, ecx
add esp, 8
cmp eax, ecx
je short loc_7f2aa2
mov edx, 03F800000h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 028h], edx
mov dword ptr [eax + 014h], edx
mov dword ptr [eax], edx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 0Ch], 020003h
loc_7f2aa2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
