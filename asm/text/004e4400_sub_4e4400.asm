.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i:near
public sub_4e4400
public loc_4e445e
.text segment byte public use32 'CODE'
sub_4e4400:
sub esp, 8
or eax, 0FFFFFFFFh
push esi
mov esi, ecx
push eax
mov word ptr [esi + 0A6h], ax
mov word ptr [esi + 0A4h], ax
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i
mov eax, dword ptr [esp + 014h]
add esp, 010h
test eax, eax
jl short loc_4e445e
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jl short loc_4e445e
mov word ptr [esi + 0A6h], ax
mov word ptr [esi + 0A4h], cx
mov al, 1
pop esi
add esp, 8
ret 4
loc_4e445e:
xor al, al
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
