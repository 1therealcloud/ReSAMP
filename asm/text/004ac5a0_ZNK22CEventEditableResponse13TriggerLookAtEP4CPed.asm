.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern aCeventeditable:byte
extern g_ikChainMan:byte
public _ZNK22CEventEditableResponse13TriggerLookAtEP4CPed
public loc_4ac5e7
public loc_4ac5fe
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse13TriggerLookAtEP4CPed:
mov eax, dword ptr [ecx]
call dword ptr [eax + 028h]
test eax, eax
je short loc_4ac5fe
mov cl, byte ptr [eax + 036h]
push 0
push 3
push 01F4h
push 03E800000h
and cl, 7
push 1
cmp cl, 3
push 0
mov ecx, offset g_ikChainMan
jne short loc_4ac5e7
mov edx, dword ptr [esp + 01Ch]
push 5
push 07D0h
push eax
push edx
push offset aCeventeditable
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov al, 1
ret 4
loc_4ac5e7:
push -1
push 07D0h
push eax
mov eax, dword ptr [esp + 028h]
push eax
push offset aCeventeditable
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_4ac5fe:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
