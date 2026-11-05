.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z:near
public sub_821e4a
public loc_821e61
.text segment byte public use32 'CODE'
sub_821e4a:
cmp dword ptr [ebp - 01Ch], 0
jne short loc_821e61
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z
loc_821e61:
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
