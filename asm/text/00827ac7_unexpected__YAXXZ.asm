.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
extern __getptd:near
public ?unexpected@@YAXXZ
public loc_827ada
.text segment byte public use32 'CODE'
?unexpected@@YAXXZ:
call near ptr __getptd
cmp dword ptr [eax + 070h], 0
je short loc_827ada
call near ptr __getptd
call dword ptr [eax + 070h]
loc_827ada:
jmp near ptr ?terminate@@YAXXZ
.text ends
end
