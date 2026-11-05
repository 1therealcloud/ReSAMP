.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern sub_600fb0:near
public _ZN23CTaskSimpleThrowControl13MakeAbortableEP4CPediPK6CEvent
public loc_61f9ea
.text segment byte public use32 'CODE'
_ZN23CTaskSimpleThrowControl13MakeAbortableEP4CPediPK6CEvent:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_600fb0
test eax, eax
je short loc_61f9ea
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 010h]
push ecx
push esi
mov ecx, eax
call dword ptr [edx + 018h]
pop esi
ret 0Ch
loc_61f9ea:
mov al, 1
pop esi
ret 0Ch
.text ends
end
