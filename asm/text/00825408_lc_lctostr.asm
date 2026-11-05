.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __strcats:near
extern _strcpy_0:near
extern a__0:byte
extern a__1:byte
public ___lc_lctostr
public loc_825435
public loc_825455
.text segment byte public use32 'CODE'
___lc_lctostr:
push esi
mov esi, dword ptr [esp + 0Ch]
push esi
push dword ptr [esp + 0Ch]
call near ptr _strcpy_0
lea eax, [esi + 040h]
cmp byte ptr [eax], 0
pop ecx
pop ecx
je short loc_825435
push eax
push offset a__1
push 2
push dword ptr [esp + 014h]
call near ptr __strcats
add esp, 010h
loc_825435:
lea eax, [esi + 080h]
cmp byte ptr [eax], 0
pop esi
je short loc_825455
push eax
push offset a__0
push 2
push dword ptr [esp + 010h]
call near ptr __strcats
add esp, 010h
loc_825455:
ret
.text ends
end
