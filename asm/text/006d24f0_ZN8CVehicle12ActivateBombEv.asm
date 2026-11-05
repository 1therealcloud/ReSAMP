.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN8CGarages14TriggerMessageEPcsts:near
extern aGa_12:byte
public _ZN8CVehicle12ActivateBombEv
public loc_6d253b
public loc_6d2560
.text segment byte public use32 'CODE'
_ZN8CVehicle12ActivateBombEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 04A8h]
mov cl, al
and cl, 7
cmp cl, 1
jne short loc_6d253b
and al, 0FCh
or al, 4
push -1
mov byte ptr [esi + 04A8h], al
mov word ptr [esi + 04DEh], 01B58h
call near ptr _Z13FindPlayerPedi
push -1
push 0BB8h
push -1
push offset aGa_12
mov dword ptr [esi + 04E0h], eax
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 014h
pop esi
ret
loc_6d253b:
cmp cl, 2
jne short loc_6d2560
push -1
push 0BB8h
and al, 0FDh
or al, 5
push -1
push offset aGa_12
mov byte ptr [esi + 04A8h], al
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
loc_6d2560:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
