.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16CountCompsInRulei:near
extern random:near
public _Z15ChooseComponentii
public loc_4c7fc2
public loc_4c7fe5
public loc_4c800f
public loc_4c8025
public loc_4c802c
.text segment byte public use32 'CODE'
_Z15ChooseComponentii:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 3
push esi
db 077h,06Ah ; ja 0x4c8025
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4c802c]
dd offset loc_4c802c
loc_4c7fc2:
mov esi, dword ptr [esp + 0Ch]
push esi
call near ptr _Z16CountCompsInRulei
push eax
push 0
call near ptr random
mov ecx, eax
shl ecx, 2
mov eax, esi
sar eax, cl
add esp, 0Ch
pop esi
and eax, 0Fh
ret
loc_4c7fe5:
mov esi, dword ptr [esp + 0Ch]
push esi
call near ptr _Z16CountCompsInRulei
push eax
push -1
call near ptr random
add esp, 0Ch
cmp eax, -1
je short loc_4c8025
lea ecx, [eax*4]
mov eax, esi
sar eax, cl
pop esi
and eax, 0Fh
ret
loc_4c800f:
pop esi
mov dword ptr [esp + 8], 5
mov dword ptr [esp + 4], 0
jmp near ptr random
loc_4c8025:
or eax, 0FFFFFFFFh
pop esi
ret
mov edi, edi
loc_4c802c:
dd offset loc_4c7fc2
dd offset loc_4c7fc2
dd offset loc_4c7fe5
dd offset loc_4c800f
nop
nop
nop
nop
.text ends
end
