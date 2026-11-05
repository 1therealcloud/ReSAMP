.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern _eh_handler_439600:near
public _ZN6CCheat12JetpackCheatEv
public loc_43965f
public loc_439661
public loc_4396af
.text segment byte public use32 'CODE'
_ZN6CCheat12JetpackCheatEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_439600
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 047Ch]
add esp, 4
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
jne short loc_4396af
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_43965f
push 0
push 0
push 041200000h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity
jmp short loc_439661
loc_43965f:
xor eax, eax
loc_439661:
push 0
push eax
push 3
lea ecx, [esp + 010h]
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
push -1
mov dword ptr [esp + 028h], 1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
push 0
lea ecx, [esp + 8]
push ecx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 4]
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
loc_4396af:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret
db 090h,090h
.text ends
end
