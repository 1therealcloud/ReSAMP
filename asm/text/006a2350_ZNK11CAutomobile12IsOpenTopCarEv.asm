.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile12IsOpenTopCarEv
public loc_6a236e
public loc_6a2388
public loc_6a238b
.text segment byte public use32 'CODE'
_ZNK11CAutomobile12IsOpenTopCarEv:
mov ax, word ptr [ecx + 022h]
cmp ax, 01E0h
jne short loc_6a236e
mov dl, byte ptr [ecx + 0438h]
test dl, dl
je short loc_6a236e
mov dl, byte ptr [ecx + 0439h]
test dl, dl
jne short loc_6a2388
loc_6a236e:
cmp ax, 01B7h
jne short loc_6a238b
mov al, byte ptr [ecx + 0438h]
test al, al
je short loc_6a238b
mov al, byte ptr [ecx + 0439h]
test al, al
je short loc_6a238b
loc_6a2388:
mov al, 1
ret
loc_6a238b:
xor al, al
ret
db 090h,090h
.text ends
end
