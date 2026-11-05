.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public CEventDraggedOutCar__m14
public loc_4ad3b4
.text segment byte public use32 'CODE'
CEventDraggedOutCar__m14:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_4ad3b4
pop esi
ret 4
loc_4ad3b4:
mov eax, dword ptr [esi + 014h]
test eax, eax
setne al
pop esi
ret 4
.text ends
end
