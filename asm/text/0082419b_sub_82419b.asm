.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HeapFree:byte
extern __SEH_epilog:near
extern hHeap:byte
public sub_82419b
public loc_82419c
public loc_8241aa
.text segment byte public use32 'CODE'
sub_82419b:
push esi
loc_82419c:
push 0
push dword ptr ds:[hHeap]
call dword ptr ds:[HeapFree]
loc_8241aa:
call near ptr __SEH_epilog
ret
.text ends
end
