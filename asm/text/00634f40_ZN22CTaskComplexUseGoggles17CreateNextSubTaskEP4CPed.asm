.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4CPed12PutOnGogglesEv:near
extern _ZN4CPed14TakeOffGogglesEv:near
public _ZN22CTaskComplexUseGoggles17CreateNextSubTaskEP4CPed
public loc_634f60
public loc_634f7d
.text segment byte public use32 'CODE'
_ZN22CTaskComplexUseGoggles17CreateNextSubTaskEP4CPed:
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0645h
je short loc_634f60
dec eax
jne short loc_634f7d
mov ecx, dword ptr [esp + 4]
call near ptr _ZN4CPed14TakeOffGogglesEv
xor eax, eax
ret 4
loc_634f60:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZN4CPed12PutOnGogglesEv
push 091h
lea ecx, [esi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
pop esi
loc_634f7d:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
