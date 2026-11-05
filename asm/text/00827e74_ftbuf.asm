.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __flush:near
public __ftbuf
public loc_827e9c
public loc_827e9d
.text segment byte public use32 'CODE'
__ftbuf:
cmp dword ptr [esp + 4], 0
je short loc_827e9d
push esi
mov esi, dword ptr [esp + 0Ch]
test byte ptr [esi + 0Dh], 010h
je short loc_827e9c
push esi
call near ptr __flush
and byte ptr [esi + 0Dh], 0EEh
and dword ptr [esi + 018h], 0
and dword ptr [esi], 0
and dword ptr [esi + 8], 0
pop ecx
loc_827e9c:
pop esi
loc_827e9d:
ret
.text ends
end
