.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b488c:near
public sub_7b4d26
public loc_7b4d43
public loc_7b4d45
.text segment byte public use32 'CODE'
sub_7b4d26:
mov eax, dword ptr [ecx + 098h]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 0F4000000h
jne short loc_7b4d43
mov edx, 01000000h
jmp short loc_7b4d45
loc_7b4d43:
xor edx, edx
loc_7b4d45:
push 0
push edx
push dword ptr [eax + 4]
push dword ptr [eax + 0Ch]
push dword ptr [eax + 8]
push dword ptr [eax + 010h]
push 7
call near ptr sub_7b488c
ret
.text ends
end
