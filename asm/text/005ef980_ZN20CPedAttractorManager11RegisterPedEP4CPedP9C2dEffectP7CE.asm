.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPedAttractor__allocate:near
extern _ZN13CPedAttractor11RegisterPedEP4CPed:near
extern _ZN16CPedAtmAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN17CPedParkAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN17CPedSeatAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN17CPedStepAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN17CPedStopAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN18CPedPizzaAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN19CPedLookAtAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN20CPedShelterAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN21CPedScriptedAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN26CPedTriggerScriptAttractorC2EP9C2dEffectP7CEntityi:near
extern _ZN6CPools20ms_pPedAttractorPoolE:byte
extern _eh_handler_5ef980:near
extern sub_5ee400:near
public _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
public loc_5ef9aa
public loc_5ef9b2
public loc_5ef9c0
public loc_5ef9cd
public loc_5ef9d2
public loc_5ef9e6
public loc_5ef9ed
public loc_5efa1f
public loc_5efa51
public loc_5efa83
public loc_5efab5
public loc_5efae7
public loc_5efb19
public loc_5efb4b
public loc_5efb76
public loc_5efba1
public loc_5efbcc
public loc_5efbce
public loc_5efbf0
public def_5EF9DF
public jpt_5EF9DF
.text segment byte public use32 'CODE'
_ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5ef980
push eax
mov eax, dword ptr [esp + 020h]
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [eax + 4]
push ebp
push esi
xor ebp, ebp
test ebx, ebx
push edi
jne short loc_5ef9aa
xor edx, edx
jmp short loc_5ef9b2
loc_5ef9aa:
mov edx, dword ptr [eax + 8]
sub edx, ebx
sar edx, 2
loc_5ef9b2:
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 024h]
xor ecx, ecx
test edx, edx
jle short loc_5ef9d2
loc_5ef9c0:
mov eax, dword ptr [ebx + ecx*4]
cmp dword ptr [eax + 4], esi
jne short loc_5ef9cd
cmp dword ptr [eax + 8], edi
db 074h,019h ; je 0x5ef9e6
loc_5ef9cd:
inc ecx
cmp ecx, edx
jl short loc_5ef9c0
loc_5ef9d2:
movzx eax, byte ptr [esi + 034h]
cmp eax, 9
db 0Fh,087h,01Dh,02h,00h,00h ; ja 0x5efbfc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5efc14]
dd offset jpt_5EF9DF
loc_5ef9e6:
mov ebp, eax
jmp near ptr loc_5efbf0
loc_5ef9ed:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN16CPedAtmAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efa1f:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN17CPedSeatAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efa51:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN17CPedStopAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efa83:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN18CPedPizzaAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efab5:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN20CPedShelterAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efae7:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN26CPedTriggerScriptAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efb19:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 6
je near ptr loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN19CPedLookAtAttractorC2EP9C2dEffectP7CEntityi
jmp near ptr loc_5efbce
loc_5efb4b:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 7
je short loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN21CPedScriptedAttractorC2EP9C2dEffectP7CEntityi
jmp short loc_5efbce
loc_5efb76:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 8
je short loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN17CPedParkAttractorC2EP9C2dEffectP7CEntityi
jmp short loc_5efbce
loc_5efba1:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
call near ptr _CPool_CPedAttractor__allocate
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 9
je short loc_5efbcc
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edi
push esi
mov ecx, eax
call near ptr _ZN17CPedStepAttractorC2EP9C2dEffectP7CEntityi
jmp short loc_5efbce
loc_5efbcc:
xor eax, eax
loc_5efbce:
mov ecx, dword ptr [esp + 030h]
lea edx, [esp + 02Ch]
push edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr sub_5ee400
mov ebp, dword ptr [esp + 02Ch]
test ebp, ebp
je short def_5EF9DF
loc_5efbf0:
mov eax, dword ptr [esp + 020h]
push eax
mov ecx, ebp
call near ptr _ZN13CPedAttractor11RegisterPedEP4CPed
def_5EF9DF:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov eax, ebp
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 014h
nop
jpt_5EF9DF:
dd offset loc_5ef9ed
dd offset loc_5efa1f
dd offset loc_5efa51
dd offset loc_5efa83
dd offset loc_5efab5
dd offset loc_5efae7
dd offset loc_5efb19
dd offset loc_5efb4b
dd offset loc_5efb76
dd offset loc_5efba1
nop
nop
nop
nop
.text ends
end
