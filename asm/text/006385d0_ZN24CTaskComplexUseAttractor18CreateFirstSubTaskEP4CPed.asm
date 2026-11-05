.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleUseAtm@@QAE@XZ:near
extern CTaskComplexSitDownThenIdleThenStandUp__ctor:near
extern CTaskComplexSunbathe__constructor:near
extern CTaskComplexUseScriptedAttractor__constructor:near
extern CTaskComplexWaitForBus__ctor:near
extern CTaskComplexWaitForDryWeather__ctor:near
extern _Z22GetPedAttractorManagerv:near
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN17CScriptsForBrains37StartAttractorScriptBrainWithThisNameEPKcP7CEntityh:near
extern _ZN17CScriptsForBrains41HasAttractorScriptBrainWithThisNameLoadedEPKc:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN23CScriptedBrainTaskStore5ClearEP4CPed:near
extern _ZN28CTaskComplexUseScriptedBrainC2EPKc:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6385d0:near
extern g_InterestingEvents:byte
extern random:near
extern sub_5ec980:near
public _ZN24CTaskComplexUseAttractor18CreateFirstSubTaskEP4CPed
public loc_638615
public loc_63863f
public loc_638657
public loc_63866b
public loc_6386b6
public loc_6386e0
public loc_638725
public loc_63874f
public loc_63879d
public loc_6387be
public loc_6387f8
public loc_638836
public loc_63885d
public loc_638884
public loc_638886
public def_63860E
public loc_6388a5
public jpt_63860E
.text segment byte public use32 'CODE'
_ZN24CTaskComplexUseAttractor18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6385d0
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
push edi
push ebx
mov ebp, ecx
push 3
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx]
xor esi, esi
call dword ptr [eax]
cmp eax, 9
db 0Fh,087h,086h,02h,00h,00h ; ja 0x638894
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6388d0]
dd offset jpt_63860E
loc_638615:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_638884
mov ecx, eax
call near ptr ??0CTaskSimpleUseAtm@@QAE@XZ
jmp near ptr loc_638886
loc_63863f:
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 028h
jle short loc_638657
mov edi, 098967Fh
jmp short loc_63866b
loc_638657:
push 0EA60h
push 03A98h
call near ptr random
add esp, 8
mov edi, eax
loc_63866b:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
test esi, esi
mov dword ptr [esp + 018h], 1
je near ptr loc_638884
mov edx, dword ptr [ebx + 0474h]
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx]
shr edx, 015h
and edx, 0FFFFFF01h
push edx
call dword ptr [eax]
cmp eax, 9
sete cl
push ecx
push edi
mov ecx, esi
call near ptr CTaskComplexSitDownThenIdleThenStandUp__ctor
jmp near ptr loc_638886
loc_6386b6:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr loc_638884
mov ecx, eax
call near ptr CTaskComplexWaitForBus__ctor
jmp near ptr loc_638886
loc_6386e0:
push 02EE0h
push 01770h
call near ptr random
push 020h
mov esi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr loc_638884
push 041000000h
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_638886
loc_638725:
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je near ptr loc_638884
mov ecx, eax
call near ptr CTaskComplexWaitForDryWeather__ctor
jmp near ptr loc_638886
loc_63874f:
test dword ptr [ebx + 0474h], 0800000h
jne near ptr def_63860E
mov edx, dword ptr [ebp + 0Ch]
add edx, 084h
push edx
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains41HasAttractorScriptBrainWithThisNameLoadedEPKc
test al, al
je near ptr def_63860E
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx + 8]
test eax, eax
je near ptr def_63860E
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 4
jne short loc_63879d
test byte ptr [eax + 0143h], 1
je short loc_6387be
loc_63879d:
mov eax, dword ptr [ebx + 0474h]
shr eax, 015h
and eax, 0FFFFFF01h
push eax
add ecx, 084h
push ebx
push ecx
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains37StartAttractorScriptBrainWithThisNameEPKcP7CEntityh
loc_6387be:
push ebx
call near ptr _ZN23CScriptedBrainTaskStore5ClearEP4CPed
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 8
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr loc_638884
mov ecx, dword ptr [ebp + 0Ch]
add ecx, 084h
push ecx
mov ecx, eax
call near ptr _ZN28CTaskComplexUseScriptedBrainC2EPKc
jmp near ptr loc_638886
loc_6387f8:
push 01770h
push 0BB8h
call near ptr random
push 020h
mov esi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 6
je short loc_638884
push 041000000h
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_638886
loc_638836:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 7
je short loc_638884
mov edx, dword ptr [ebp + 0Ch]
push edx
mov ecx, eax
call near ptr CTaskComplexUseScriptedAttractor__constructor
jmp short loc_638886
loc_63885d:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 8
je short loc_638884
push 1
push 0
mov ecx, eax
call near ptr CTaskComplexSunbathe__constructor
jmp short loc_638886
loc_638884:
xor eax, eax
loc_638886:
mov esi, eax
test esi, esi
mov dword ptr [esp + 018h], 0FFFFFFFFh
jne short loc_6388a5
def_63860E:
mov eax, dword ptr [ebp + 0Ch]
push eax
push ebx
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec980
loc_6388a5:
mov eax, dword ptr [ebx + 0474h]
mov ecx, dword ptr [esp + 010h]
and eax, 0FFDFFFFFh
mov dword ptr [ebx + 0474h], eax
pop edi
mov eax, esi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_63860E:
dd offset loc_638615
dd offset loc_63863f
dd offset loc_6386b6
dd offset loc_6386e0
dd offset loc_638725
dd offset loc_63874f
dd offset loc_6387f8
dd offset loc_638836
dd offset loc_63885d
dd offset loc_63863f
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
