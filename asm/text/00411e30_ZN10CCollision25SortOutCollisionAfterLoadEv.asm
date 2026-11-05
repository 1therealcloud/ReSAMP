.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN9CColStore13LoadCollisionE7CVectorb:near
extern unk_b6f9cc:byte
extern unk_b6f9d0:byte
extern unk_b6f9d4:byte
public _ZN10CCollision25SortOutCollisionAfterLoadEv
.text segment byte public use32 'CODE'
_ZN10CCollision25SortOutCollisionAfterLoadEv:
mov ecx, dword ptr ds:[unk_b6f9cc]
mov edx, dword ptr ds:[unk_b6f9d0]
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr ds:[unk_b6f9d4]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN9CColStore13LoadCollisionE7CVectorb
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
