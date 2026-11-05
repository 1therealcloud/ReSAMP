.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN10CCullZones8NoPoliceEv:near
extern _ZN25CTaskComplexPolicePursuit12ClearPursuitEP4CPed:near
extern _ZN7CWanted11IsInPursuitEP7CCopPed:near
extern _ZN7CWanted16RemovePursuitCopEP7CCopPed:near
extern _ZN7CWanted23RemoveExcessPursuitCopsEv:near
extern fZero:byte
public _ZN25CTaskComplexPolicePursuit14PersistPursuitEP4CPed
public loc_68be07
public loc_68be1a
public loc_68be3c
public loc_68be50
public loc_68be5b
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuit14PersistPursuitEP4CPed:
push ebx
push esi
push edi
push -1
mov esi, ecx
call near ptr _Z16FindPlayerWantedi
mov edi, dword ptr [esp + 014h]
fld dword ptr [edi + 0540h]
mov ebx, eax
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 041h
jnp short loc_68be1a
call near ptr _ZN10CCullZones8NoPoliceEv
test al, al
je short loc_68be07
mov al, byte ptr [esi + 0Ch]
test al, 1
jne short loc_68be07
mov ecx, dword ptr [edi + 046Ch]
test ch, 8
je short loc_68be5b
or al, 3
jmp short loc_68be50
loc_68be07:
test byte ptr [esi + 0Ch], 2
je short loc_68be3c
call near ptr _ZN10CCullZones8NoPoliceEv
test al, al
jne short loc_68be3c
and byte ptr [esi + 0Ch], 0FCh
loc_68be1a:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_68be5b
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
push edi
mov ecx, eax
call near ptr _ZN7CWanted16RemovePursuitCopEP7CCopPed
jmp short loc_68be5b
loc_68be3c:
mov eax, dword ptr [ebx + 02Ch]
test eax, eax
jne short loc_68be5b
mov al, byte ptr [esi + 0Ch]
test al, 1
je short loc_68be5b
test al, 2
jne short loc_68be5b
and al, 0FCh
loc_68be50:
mov ecx, esi
push edi
mov byte ptr [esi + 0Ch], al
call near ptr _ZN25CTaskComplexPolicePursuit12ClearPursuitEP4CPed
loc_68be5b:
mov ecx, ebx
call near ptr _ZN7CWanted23RemoveExcessPursuitCopsEv
push edi
mov ecx, ebx
call near ptr _ZN7CWanted11IsInPursuitEP7CCopPed
pop edi
pop esi
pop ebx
ret 4
.text ends
end
