.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern sub_4f51f0:near
extern sub_4f5310:near
extern sub_4f53d0:near
extern sub_4f54f0:near
extern sub_4f56d0:near
extern sub_4f7f20:near
extern unk_862cd8:byte
extern unk_862cf8:byte
extern unk_862d30:byte
extern unk_8cbbe0:byte
extern unk_8cbbe4:byte
extern unk_8cbbe8:byte
extern unk_8cbbec:byte
public _ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams
public loc_4fca64
public loc_4fcab8
public loc_4fcaba
public loc_4fcadb
public loc_4fcb42
public loc_4fcb9e
public loc_4fcba0
public loc_4fcbdf
public loc_4fcc08
public loc_4fcc35
public loc_4fcc9e
public loc_4fcca0
public loc_4fccdf
public loc_4fcd10
public loc_4fcd76
public loc_4fcdb3
public loc_4fcdb5
public loc_4fcdf4
public loc_4fcdfa
public loc_4fce25
public loc_4fce52
public loc_4fce60
public loc_4fce79
public loc_4fcec8
public loc_4fcedc
public loc_4fcf2b
public loc_4fcf37
public loc_4fcf39
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
push esi
mov esi, ecx
mov dword ptr [esi + 0144h], eax
mov al, byte ptr [esi + 0A9h]
cmp al, 1
push edi
jne near ptr loc_4fcc35
mov ax, word ptr [esp + 010h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_4fcb42
fld dword ptr ds:[unk_8cbbe4]
mov byte ptr [esi + 0A9h], al
fadd dword ptr [esi + 023Ch]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4fca64
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fca64:
mov edi, dword ptr [esp + 014h]
fst dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esi + 023Ch]
push ecx
push edi
mov ecx, esi
call near ptr sub_4f51f0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 023Ch]
push edx
push edi
mov ecx, esi
call near ptr sub_4f5310
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + 0F8h]
xor ebx, ebx
cmp eax, ebx
fstp dword ptr [esp + 010h]
je short loc_4fcab8
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + 01Ch]
mov dword ptr [eax + 014h], ecx
jmp short loc_4fcaba
loc_4fcab8:
fstp st(0)
loc_4fcaba:
fld dword ptr ds:[unk_8cbbe8]
fadd dword ptr [esi + 0240h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4fcadb
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fcadb:
fst dword ptr [esp + 010h]
fst dword ptr [esi + 0240h]
fcomp qword ptr ds:[unk_862cd8]
fnstsw ax
test ah, 5
jp near ptr loc_4fcc08
mov edx, dword ptr [esp + 010h]
push edx
push edi
mov ecx, esi
call near ptr sub_4f53d0
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esi + 0240h]
push eax
push edi
mov ecx, esi
call near ptr sub_4f54f0
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 0D8h]
mov esi, dword ptr [esi + 0F0h]
cmp esi, ebx
fstp dword ptr [esp + 010h]
je near ptr loc_4fcf37
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esi + 01Ch]
pop edi
mov dword ptr [esi + 014h], ecx
pop esi
pop ebx
ret 0Ch
loc_4fcb42:
xor ebx, ebx
db 066h,03Dh,02h,00h ; cmp ax, 2
jne near ptr loc_4fcbdf
mov edi, dword ptr [esp + 014h]
push ebx
push edi
mov ecx, esi
mov byte ptr [esi + 0A9h], al
mov dword ptr [esi + 0240h], ebx
call near ptr sub_4f51f0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0240h]
push edx
push edi
mov ecx, esi
call near ptr sub_4f5310
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + 0F8h]
cmp eax, ebx
fstp dword ptr [esp + 010h]
je short loc_4fcb9e
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + 01Ch]
mov dword ptr [eax + 014h], ecx
jmp short loc_4fcba0
loc_4fcb9e:
fstp st(0)
loc_4fcba0:
push ebx
push edi
mov ecx, esi
mov dword ptr [esi + 023Ch], ebx
call near ptr sub_4f53d0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 023Ch]
push edx
push edi
mov ecx, esi
call near ptr sub_4f54f0
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push 1
mov ecx, esi
call near ptr sub_4f7f20
pop edi
pop esi
pop ebx
ret 0Ch
loc_4fcbdf:
mov byte ptr [esi + 0A9h], bl
mov ecx, dword ptr [esi + 0F8h]
cmp ecx, ebx
je short loc_4fcc08
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], ebx
loc_4fcc08:
mov ecx, dword ptr [esi + 0F0h]
cmp ecx, ebx
je near ptr loc_4fcf39
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
pop edi
mov dword ptr [esi + 0F0h], ebx
pop esi
pop ebx
ret 0Ch
loc_4fcc35:
cmp al, 2
jne near ptr loc_4fce52
mov ax, word ptr [esp + 010h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_4fccdf
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
push ebx
push edi
mov ecx, esi
mov byte ptr [esi + 0A9h], al
mov dword ptr [esi + 0240h], ebx
call near ptr sub_4f53d0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0240h]
push edx
push edi
mov ecx, esi
call near ptr sub_4f54f0
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + 0F0h]
cmp eax, ebx
fstp dword ptr [esp + 010h]
je short loc_4fcc9e
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + 01Ch]
mov dword ptr [eax + 014h], ecx
jmp short loc_4fcca0
loc_4fcc9e:
fstp st(0)
loc_4fcca0:
push ebx
push edi
mov ecx, esi
mov dword ptr [esi + 023Ch], ebx
call near ptr sub_4f51f0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 023Ch]
push edx
push edi
mov ecx, esi
call near ptr sub_4f5310
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push 2
mov ecx, esi
call near ptr sub_4f7f20
pop edi
pop esi
pop ebx
ret 0Ch
loc_4fccdf:
db 066h,03Dh,02h,00h ; cmp ax, 2
jne near ptr loc_4fcdfa
fld dword ptr ds:[unk_8cbbec]
mov byte ptr [esi + 0A9h], al
fadd dword ptr [esi + 023Ch]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4fcd10
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fcd10:
mov edi, dword ptr [esp + 014h]
fst dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fstp dword ptr [esi + 023Ch]
push edx
push edi
mov ecx, esi
call near ptr sub_4f53d0
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esi + 023Ch]
push eax
push edi
mov ecx, esi
call near ptr sub_4f54f0
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push ecx
push edx
push 1
mov ecx, esi
call near ptr sub_4f56d0
fld dword ptr ds:[unk_8cbbe0]
fadd dword ptr [esi + 0240h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4fcd76
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fcd76:
fcom qword ptr ds:[unk_862cd8]
fst dword ptr [esi + 0240h]
fnstsw ax
test ah, 5
jp short loc_4fcdf4
fcom qword ptr ds:[unk_862d30]
fnstsw ax
test ah, 041h
jne short loc_4fcdb3
fcomp qword ptr ds:[unk_862cf8]
fnstsw ax
test ah, 5
jp short loc_4fcdb5
mov eax, dword ptr [esp + 018h]
mov eax, dword ptr [eax + 010h]
or byte ptr [eax + 042Bh], 020h
jmp short loc_4fcdb5
loc_4fcdb3:
fstp st(0)
loc_4fcdb5:
mov ecx, dword ptr [esi + 0240h]
push ecx
push edi
mov ecx, esi
call near ptr sub_4f51f0
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0240h]
push edx
push edi
mov ecx, esi
call near ptr sub_4f5310
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push 2
mov ecx, esi
call near ptr sub_4f56d0
pop edi
pop esi
pop ebx
ret 0Ch
loc_4fcdf4:
fstp st(0)
xor ebx, ebx
jmp short loc_4fce25
loc_4fcdfa:
xor ebx, ebx
mov byte ptr [esi + 0A9h], bl
mov ecx, dword ptr [esi + 0F0h]
cmp ecx, ebx
je short loc_4fce25
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F0h], ebx
loc_4fce25:
mov ecx, dword ptr [esi + 0F8h]
cmp ecx, ebx
je near ptr loc_4fcf39
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
pop edi
mov dword ptr [esi + 0F8h], ebx
pop esi
pop ebx
ret 0Ch
loc_4fce52:
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_4fce60
cmp al, 0Ah
jne near ptr loc_4fcf2b
loc_4fce60:
mov cx, word ptr [esp + 010h]
cmp cx, 1
jne short loc_4fcec8
db 03Ah,0C3h ; cmp al, bl
jne short loc_4fce79
push ebx
push 067h
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_4fce79:
mov edi, dword ptr [esp + 014h]
mov ebx, 03F800000h
push ebx
push edi
mov ecx, esi
mov byte ptr [esi + 0A9h], 1
mov dword ptr [esi + 0240h], ebx
mov dword ptr [esi + 023Ch], ebx
call near ptr sub_4f51f0
fstp dword ptr [esp + 010h]
push ebx
push edi
mov ecx, esi
call near ptr sub_4f5310
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push edx
push eax
push 2
mov ecx, esi
call near ptr sub_4f7f20
pop edi
pop esi
pop ebx
ret 0Ch
loc_4fcec8:
cmp cx, 2
jne short loc_4fcf2b
db 03Ah,0C3h ; cmp al, bl
jne short loc_4fcedc
push ebx
push 067h
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_4fcedc:
mov edi, dword ptr [esp + 014h]
mov ebx, 03F800000h
push ebx
push edi
mov ecx, esi
mov byte ptr [esi + 0A9h], 2
mov dword ptr [esi + 0240h], ebx
mov dword ptr [esi + 023Ch], ebx
call near ptr sub_4f53d0
fstp dword ptr [esp + 010h]
push ebx
push edi
mov ecx, esi
call near ptr sub_4f54f0
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push ecx
push edx
push 1
mov ecx, esi
call near ptr sub_4f7f20
pop edi
pop esi
pop ebx
ret 0Ch
loc_4fcf2b:
pop edi
mov byte ptr [esi + 0A9h], bl
pop esi
pop ebx
ret 0Ch
loc_4fcf37:
fstp st(0)
loc_4fcf39:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h
.text ends
end
