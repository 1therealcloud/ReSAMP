.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwEngineInitPK17RwMemoryFunctionsjj:near
extern _Z12RwEngineOpenP18RwEngineOpenParams:near
extern _Z12RwEngineTermv:near
extern _Z13RwEngineClosev:near
extern _Z13RwEngineStartv:near
extern _Z14psSelectDevicev:near
extern _Z15AppEventHandler7RsEventPv:near
extern _Z19psInstallFileSystemv:near
extern _Z20psGetMemoryFunctionsv:near
extern _Z22RwTextureSetMipmappingi:near
extern _Z22psNativeTextureSupportv:near
extern _Z26RwTextureSetAutoMipmappingi:near
public _Z14RsRwInitializePv
public loc_619ccd
public loc_619ce2
public loc_619ce6
public loc_619d1b
public loc_619d1f
public loc_619d24
public loc_619d2e
.text segment byte public use32 'CODE'
_Z14RsRwInitializePv:
push ecx
push 0400000h
push 0
call near ptr _Z20psGetMemoryFunctionsv
push eax
call near ptr _Z12RwEngineInitPK17RwMemoryFunctionsjj
add esp, 0Ch
test eax, eax
je short loc_619ce2
push 0
push 3
call near ptr _Z15AppEventHandler7RsEventPv
call near ptr _Z19psInstallFileSystemv
push 0
push 9
call near ptr _Z15AppEventHandler7RsEventPv
add esp, 010h
cmp eax, 2
je short loc_619ccd
test eax, eax
je short loc_619ce2
loc_619ccd:
push 0
push 4
call near ptr _Z15AppEventHandler7RsEventPv
add esp, 8
cmp eax, 2
je short loc_619ce6
test eax, eax
jne short loc_619ce6
loc_619ce2:
xor eax, eax
pop ecx
ret
loc_619ce6:
push esi
mov esi, dword ptr [esp + 0Ch]
lea eax, [esp + 4]
push eax
mov dword ptr [esp + 8], esi
call near ptr _Z12RwEngineOpenP18RwEngineOpenParams
add esp, 4
test eax, eax
je short loc_619d24
push esi
push 017h
call near ptr _Z15AppEventHandler7RsEventPv
add esp, 8
cmp eax, 2
jne short loc_619d1b
call near ptr _Z14psSelectDevicev
neg eax
sbb eax, eax
neg eax
loc_619d1b:
test eax, eax
jne short loc_619d2e
loc_619d1f:
call near ptr _Z13RwEngineClosev
loc_619d24:
call near ptr _Z12RwEngineTermv
xor eax, eax
pop esi
pop ecx
ret
loc_619d2e:
call near ptr _Z13RwEngineStartv
test eax, eax
je short loc_619d1f
push 0
push 0Ah
call near ptr _Z15AppEventHandler7RsEventPv
call near ptr _Z22psNativeTextureSupportv
push 1
call near ptr _Z22RwTextureSetMipmappingi
push 0
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 010h
mov eax, 1
pop esi
pop ecx
ret
db 090h,090h
.text ends
end
