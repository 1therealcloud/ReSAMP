.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Interior_stuff_ctor:near
extern Interior_stuff_dtor:near
extern _ZN10Interior_cC2Ev:near
extern _ZN10Interior_cD2Ev:near
extern _ZN6List_cC2Ev:near
extern __vector_constructor:near
extern _eh_handler_5984c0:near
public _ZN17InteriorManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN17InteriorManager_cC2Ev:
push -1
push offset _eh_handler_5984c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push offset _ZN10Interior_cD2Ev
push offset _ZN10Interior_cC2Ev
push 8
mov esi, ecx
push 0794h
push esi
mov dword ptr [esp + 018h], esi
call near ptr __vector_constructor
lea ecx, [esi + 03CA0h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cC2Ev
push offset Interior_stuff_dtor
push offset Interior_stuff_ctor
push 8
push 0BCh
lea eax, [esi + 03CACh]
push eax
mov byte ptr [esp + 024h], 1
call near ptr __vector_constructor
lea ecx, [esi + 0428Ch]
mov byte ptr [esp + 010h], 2
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 04298h]
mov byte ptr [esp + 010h], 3
call near ptr _ZN6List_cC2Ev
mov ecx, dword ptr [esp + 8]
mov eax, 049742400h
mov dword ptr [esi + 04740h], eax
mov dword ptr [esi + 0474Ch], eax
mov eax, 0C9742400h
mov dword ptr [esi + 04748h], eax
mov dword ptr [esi + 04744h], eax
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
