.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
public _ZN7CObject29GetLightingFromCollisionBelowEv
public loc_59fd12
public loc_59fd15
public loc_59fd49
.text segment byte public use32 'CODE'
_ZN7CObject29GetLightingFromCollisionBelowEv:
sub esp, 030h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_59fd12
add eax, 030h
jmp short loc_59fd15
loc_59fd12:
lea eax, [esi + 4]
loc_59fd15:
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
push 0C47A0000h
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_59fd49
mov al, byte ptr [esp + 02Dh]
mov byte ptr [esi + 0149h], al
loc_59fd49:
pop esi
add esp, 030h
ret
db 090h,090h
.text ends
end
