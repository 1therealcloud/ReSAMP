.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
public _ZN26CAEGlobalWeaponAudioEntity18PickAmbientGunFireERiR11eWeaponTypeS0_
public loc_4df028
public loc_4df056
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntity18PickAmbientGunFireERiR11eWeaponTypeS0_:
push 1
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
sub eax, 0
je short loc_4df028
dec eax
jne short loc_4df056
push 4
push 2
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push 04B0h
mov dword ptr [ecx], eax
push 01F4h
mov dword ptr [edx], 016h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
mov dword ptr [ecx], eax
ret 0Ch
loc_4df028:
push 0Eh
push 4
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 010h]
push 015Eh
push 05Ah
mov dword ptr [eax], 01Eh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
mov dword ptr [ecx], eax
loc_4df056:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
