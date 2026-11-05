.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
public CEventDraggedOutCar__m18
.text segment byte public use32 'CODE'
CEventDraggedOutCar__m18:
mov ecx, dword ptr [esp + 4]
push ebx
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push -1
mov ebx, eax
call near ptr _Z13FindPlayerPedi
sub ebx, eax
add esp, 4
neg ebx
sbb ebx, ebx
inc ebx
mov al, bl
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
