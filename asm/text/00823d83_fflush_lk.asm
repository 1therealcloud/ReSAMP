.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __commit:near
extern __flush:near
public __fflush_lk
public loc_823d98
public loc_823dad
.text segment byte public use32 'CODE'
__fflush_lk:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr __flush
test eax, eax
pop ecx
je short loc_823d98
or eax, 0FFFFFFFFh
pop esi
ret
loc_823d98:
test byte ptr [esi + 0Dh], 040h
je short loc_823dad
push dword ptr [esi + 010h]
call near ptr __commit
pop ecx
neg eax
sbb eax, eax
pop esi
ret
loc_823dad:
xor eax, eax
pop esi
ret
.text ends
end
