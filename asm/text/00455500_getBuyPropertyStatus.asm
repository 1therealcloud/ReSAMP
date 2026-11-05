.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aProp_3:byte
extern aProp_4:byte
extern strcasecmp:near
public _getBuyPropertyStatus
public loc_45550d
public loc_455526
.text segment byte public use32 'CODE'
_getBuyPropertyStatus:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
jne short loc_45550d
xor eax, eax
pop esi
ret
loc_45550d:
push esi
push offset aProp_3
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_455526
mov eax, 1
pop esi
ret
loc_455526:
push esi
push offset aProp_4
call near ptr strcasecmp
add esp, 8
neg eax
sbb eax, eax
and eax, 0FFFFFFFEh
add eax, 2
pop esi
ret
.text ends
end
