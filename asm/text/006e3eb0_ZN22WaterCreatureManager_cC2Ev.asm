.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15WaterCreature_cC2Ev:near
extern _ZN15WaterCreature_cD2Ev:near
extern _ZN6List_cC2Ev:near
extern __vector_constructor:near
extern _eh_handler_6e3eb0:near
public _ZN22WaterCreatureManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN22WaterCreatureManager_cC2Ev:
push -1
push offset _eh_handler_6e3eb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push offset _ZN15WaterCreature_cD2Ev
push offset _ZN15WaterCreature_cC2Ev
push 080h
mov esi, ecx
push 034h
push esi
mov dword ptr [esp + 018h], esi
call near ptr __vector_constructor
lea ecx, [esi + 01A00h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 01A0Ch]
mov byte ptr [esp + 010h], 1
call near ptr _ZN6List_cC2Ev
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
