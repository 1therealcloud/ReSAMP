.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __XcptActTab:byte
extern ___flsindex:byte
extern __imp__GetCurrentThreadId@0:byte
extern __imp__TlsAlloc@0:byte
extern __imp__TlsSetValue@8:byte
extern __mtinitlocks:near
extern __mtterm:near
extern _calloc:near
public __mtinit
public loc_827d3e
public loc_827d46
public loc_827d8b
.text segment byte public use32 'CODE'
__mtinit:
call near ptr __mtinitlocks
test eax, eax
je short loc_827d3e
call dword ptr ds:[__imp__TlsAlloc@0]
cmp eax, -1
mov dword ptr ds:[___flsindex], eax
jne short loc_827d46
loc_827d3e:
call near ptr __mtterm
xor eax, eax
ret
loc_827d46:
push esi
push 088h
push 1
call near ptr _calloc
mov esi, eax
test esi, esi
pop ecx
pop ecx
je short loc_827d8b
push esi
push dword ptr ds:[___flsindex]
call dword ptr ds:[__imp__TlsSetValue@8]
test eax, eax
je short loc_827d8b
mov dword ptr [esi + 054h], offset __XcptActTab
mov dword ptr [esi + 014h], 1
call dword ptr ds:[__imp__GetCurrentThreadId@0]
or dword ptr [esi + 4], 0FFFFFFFFh
mov dword ptr [esi], eax
xor eax, eax
inc eax
pop esi
ret
loc_827d8b:
call near ptr __mtterm
xor eax, eax
pop esi
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
