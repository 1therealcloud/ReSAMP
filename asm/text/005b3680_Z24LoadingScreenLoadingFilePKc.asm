.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13LoadingScreenPKcS0_S0_:near
extern _strrchr:near
extern aLoadingS:byte
extern aLoadingTheGame:byte
extern gString:byte
extern sprintf:near
public _Z24LoadingScreenLoadingFilePKc
public loc_5b3697
public loc_5b3699
.text segment byte public use32 'CODE'
_Z24LoadingScreenLoadingFilePKc:
push esi
mov esi, dword ptr [esp + 8]
push 05Ch
push esi
call near ptr _strrchr
add esp, 8
test eax, eax
je short loc_5b3697
inc eax
jmp short loc_5b3699
loc_5b3697:
mov eax, esi
loc_5b3699:
push eax
push offset aLoadingS
push offset gString
call near ptr sprintf
push 0
push offset gString
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 018h
pop esi
ret
db 090h
.text ends
end
