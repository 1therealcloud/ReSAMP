.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_858b4c:byte
extern unk_8abc70:byte
public _ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i
public loc_4d9cd2
public loc_4d9cf4
public loc_4d9d1e
public loc_4d9d2a
public loc_4d9d38
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
cmp eax, 0708h
jge short loc_4d9cd2
xor al, al
pop esi
ret
loc_4d9cd2:
cmp eax, 07D0h
jge short loc_4d9cf4
mov eax, dword ptr [eax*4 + unk_8abc70]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx], eax
mov dword ptr [edx], 0FFFFFFFFh
mov al, 1
pop esi
ret
loc_4d9cf4:
cmp eax, 0FFFFh
jne short loc_4d9d38
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], 0123h
mov eax, dword ptr [esp + 014h]
test eax, eax
jl short loc_4d9d2a
cmp eax, 4
jge short loc_4d9d2a
and eax, 080000001h
jns short loc_4d9d1e
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_4d9d1e:
mov ecx, dword ptr [esp + 010h]
shl eax, 1
mov dword ptr [ecx], eax
mov al, 1
pop esi
ret
loc_4d9d2a:
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx], 0
mov al, 1
pop esi
ret
loc_4d9d38:
add eax, 0FFFFF830h
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
sub esp, 8
fmul dword ptr ds:[unk_858b4c]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr [esp + 0Ch]
add eax, 093h
mov dword ptr [ecx], eax
mov eax, dword ptr [esi]
sub eax, 07D0h
cdq
mov ecx, 0C8h
idiv ecx
mov eax, dword ptr [esp + 010h]
pop esi
mov dword ptr [eax], edx
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
