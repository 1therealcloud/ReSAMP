.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryInvokeRights
public loc_808ac0
public loc_808acc
public loc_808ad0
.text segment byte public use32 'CODE'
__rwPluginRegistryInvokeRights:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_808acc
mov ecx, dword ptr [esp + 0Ch]
loc_808ac0:
cmp dword ptr [eax + 8], ecx
je short loc_808ad0
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_808ac0
loc_808acc:
xor eax, eax
pop esi
ret
loc_808ad0:
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_808acc
mov edx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 018h]
push eax
push edx
call ecx
add esp, 010h
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
