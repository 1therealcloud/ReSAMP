.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern unk_c9ab88:byte
public _MatFXWorldSectorStreamWrite
.text segment byte public use32 'CODE'
_MatFXWorldSectorStreamWrite:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[unk_c9ab88]
push 4
mov edx, dword ptr [ecx + eax*1]
mov ecx, dword ptr [esp + 8]
lea eax, [esp + 010h]
mov dword ptr [esp + 010h], edx
push eax
push ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
