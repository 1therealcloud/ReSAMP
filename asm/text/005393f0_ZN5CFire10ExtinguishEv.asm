.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN5CFire10ExtinguishEv
public loc_539414
public loc_539431
public loc_53943c
public loc_539448
public loc_53944a
public loc_53944b
.text segment byte public use32 'CODE'
_ZN5CFire10ExtinguishEv:
push esi
mov esi, ecx
mov al, byte ptr [esi]
test al, 1
je short loc_53944b
mov ecx, dword ptr [esi + 024h]
and al, 0F6h
push edi
xor edi, edi
or al, 010h
cmp ecx, edi
mov dword ptr [esi + 018h], edi
mov byte ptr [esi], al
je short loc_539414
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 024h], edi
loc_539414:
mov eax, dword ptr [esi + 010h]
add esi, 010h
cmp eax, edi
je short loc_53944a
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_539431
mov dword ptr [eax + 0730h], edi
jmp short loc_53943c
loc_539431:
cmp cl, 2
jne short loc_53943c
mov dword ptr [eax + 0490h], edi
loc_53943c:
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_539448
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_539448:
mov dword ptr [esi], edi
loc_53944a:
pop edi
loc_53944b:
pop esi
ret
db 090h,090h,090h
.text ends
end
