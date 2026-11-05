.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?_Nomemory@std@@YAXXZ:near
extern __callnewh:near
extern _malloc:near
public _Znwj
public loc_8211a1
public loc_8211b1
.text segment byte public use32 'CODE'
_Znwj:
push esi
mov esi, dword ptr [esp + 8]
jmp short loc_8211b1
loc_8211a1:
push esi
call near ptr __callnewh
test eax, eax
pop ecx
jne short loc_8211b1
call near ptr ?_Nomemory@std@@YAXXZ
loc_8211b1:
push esi
call near ptr _malloc
test eax, eax
pop ecx
je short loc_8211a1
pop esi
ret
.text ends
end
