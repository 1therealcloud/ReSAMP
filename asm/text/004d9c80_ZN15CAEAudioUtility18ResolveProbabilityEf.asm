.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern fOne:byte
extern unk_858c7c:byte
public _ZN15CAEAudioUtility18ResolveProbabilityEf
public loc_4d9cb0
public loc_4d9cb4
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility18ResolveProbabilityEf:
push ecx
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
je short loc_4d9cb0
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_4d9cb4
loc_4d9cb0:
mov al, 1
pop ecx
ret
loc_4d9cb4:
xor al, al
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
