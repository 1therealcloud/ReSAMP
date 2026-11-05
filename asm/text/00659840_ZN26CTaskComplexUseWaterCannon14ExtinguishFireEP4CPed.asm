.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile16FireTruckControlEP5CFire:near
public _ZN26CTaskComplexUseWaterCannon14ExtinguishFireEP4CPed
public loc_65985f
public loc_659864
.text segment byte public use32 'CODE'
_ZN26CTaskComplexUseWaterCannon14ExtinguishFireEP4CPed:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 058Ch]
mov dl, byte ptr [ecx + 036h]
and dl, 0F8h
cmp dl, 018h
jne short loc_65985f
mov eax, dword ptr [eax + 0Ch]
test byte ptr [eax], 1
jne short loc_659864
loc_65985f:
mov al, 1
ret 4
loc_659864:
push eax
call near ptr _ZN11CAutomobile16FireTruckControlEP5CFire
xor al, al
ret 4
db 090h
.text ends
end
