.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___flsindex:byte
extern __imp__TlsFree@4:byte
extern __mtdeletelocks:near
public __mtterm
public loc_827b29
.text segment byte public use32 'CODE'
__mtterm:
call near ptr __mtdeletelocks
mov eax, dword ptr ds:[___flsindex]
cmp eax, -1
je short loc_827b29
push eax
call dword ptr ds:[__imp__TlsFree@4]
or dword ptr ds:[___flsindex], 0FFFFFFFFh
loc_827b29:
ret
.text ends
end
