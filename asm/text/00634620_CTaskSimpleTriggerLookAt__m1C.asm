.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern aTasktriggerlook:byte
extern g_ikChainMan:byte
public CTaskSimpleTriggerLookAt__m1C
public loc_63462e
public loc_634667
.text segment byte public use32 'CODE'
CTaskSimpleTriggerLookAt__m1C:
mov al, byte ptr [ecx + 02Ch]
test al, al
je short loc_63462e
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_634667
loc_63462e:
movsx eax, byte ptr [ecx + 02Dh]
mov edx, dword ptr [ecx + 028h]
push 0
push eax
mov eax, dword ptr [ecx + 024h]
push edx
xor edx, edx
mov dl, byte ptr [ecx + 020h]
push eax
lea eax, [ecx + 014h]
push edx
mov edx, dword ptr [ecx + 010h]
push eax
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + 8]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push ecx
push edx
push offset aTasktriggerlook
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_634667:
mov al, 1
ret 4
db 090h,090h,090h,090h
.text ends
end
