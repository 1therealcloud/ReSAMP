.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad14GetMeleeAttackEb
public loc_540356
public loc_54036a
public loc_540376
public loc_540382
.text segment byte public use32 'CODE'
_ZN4CPad14GetMeleeAttackEb:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540382
cmp word ptr [ecx + 022h], 0
je short loc_540356
mov al, 1
ret 4
loc_540356:
mov al, byte ptr [esp + 4]
test al, al
je short loc_540382
cmp word ptr [ecx + 020h], 0
je short loc_54036a
mov al, 2
ret 4
loc_54036a:
cmp word ptr [ecx + 01Ch], 0
je short loc_540376
mov al, 3
ret 4
loc_540376:
cmp word ptr [ecx + 01Eh], 0
je short loc_540382
mov al, 4
ret 4
loc_540382:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
