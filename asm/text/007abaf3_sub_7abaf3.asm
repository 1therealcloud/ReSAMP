.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b25ab:near
public sub_7abaf3
public loc_7abb16
public loc_7abb2c
public loc_7abb33
public loc_7abb3b
public loc_7abb48
public loc_7abb55
public loc_7abb6b
public loc_7abb7f
public loc_7abb84
public loc_7abb85
.text segment byte public use32 'CODE'
sub_7abaf3:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 4]
mov edx, eax
and dx, 080h
test dl, dl
je short loc_7abb16
push 1
call near ptr sub_7b25ab
jmp short loc_7abb85
loc_7abb16:
push esi
mov esi, eax
and esi, 0100h
je short loc_7abb33
mov edx, eax
and edx, 040h
test dl, dl
je short loc_7abb33
push 7
loc_7abb2c:
call near ptr sub_7b25ab
jmp short loc_7abb84
loc_7abb33:
test esi, esi
je short loc_7abb3b
push 2
jmp short loc_7abb2c
loc_7abb3b:
mov edx, eax
and edx, 8
test dl, dl
je short loc_7abb48
push 3
jmp short loc_7abb2c
loc_7abb48:
mov edx, eax
and edx, 010h
test dl, dl
je short loc_7abb55
push 4
jmp short loc_7abb2c
loc_7abb55:
mov edx, eax
and edx, 1
test dl, dl
je short loc_7abb6b
mov edx, eax
and edx, 2
test dl, dl
je short loc_7abb6b
push 5
jmp short loc_7abb2c
loc_7abb6b:
mov edx, eax
and edx, 2
test dl, dl
je short loc_7abb7f
and eax, 4
test al, al
je short loc_7abb7f
push 6
jmp short loc_7abb2c
loc_7abb7f:
mov eax, 080004005h
loc_7abb84:
pop esi
loc_7abb85:
ret 4
.text ends
end
