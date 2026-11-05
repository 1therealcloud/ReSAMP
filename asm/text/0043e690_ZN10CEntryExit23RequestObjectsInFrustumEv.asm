.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi:near
public _ZN10CEntryExit23RequestObjectsInFrustumEv
.text segment byte public use32 'CODE'
_ZN10CEntryExit23RequestObjectsInFrustumEv:
sub esp, 0Ch
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
fld dword ptr [eax + 028h]
mov ecx, dword ptr [ecx + 02Ch]
fld dword ptr [eax + 024h]
mov eax, dword ptr [eax + 020h]
push 020h
fstp dword ptr [esp + 8]
push ecx
lea edx, [esp + 8]
fstp dword ptr [esp + 010h]
push edx
mov dword ptr [esp + 0Ch], eax
call near ptr _ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
