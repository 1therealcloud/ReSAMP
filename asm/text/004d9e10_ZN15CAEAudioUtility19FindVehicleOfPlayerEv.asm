.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld13PlayerInFocusE:byte
public _ZN15CAEAudioUtility19FindVehicleOfPlayerEv
public loc_4d9e49
public loc_4d9e4b
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility19FindVehicleOfPlayerEv:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push esi
push 1
push eax
call near ptr _Z17FindPlayerVehicleib
push -1
mov esi, eax
call near ptr _Z13FindPlayerPedi
add esp, 0Ch
test esi, esi
jne short loc_4d9e49
test eax, eax
je short loc_4d9e49
mov eax, dword ptr [eax + 0FCh]
test eax, eax
je short loc_4d9e49
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
je short loc_4d9e4b
loc_4d9e49:
mov eax, esi
loc_4d9e4b:
pop esi
ret
db 090h,090h,090h
.text ends
end
