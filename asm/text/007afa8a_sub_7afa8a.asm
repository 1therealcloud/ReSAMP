.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aMaximumInputRe:byte
extern sub_7899a1:near
public sub_7afa8a
public loc_7afac9
public loc_7afacb
.text segment byte public use32 'CODE'
sub_7afa8a:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax], 1
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx], eax
cmp eax, dword ptr [ecx + 06Ch]
jb short loc_7afac9
mov eax, dword ptr [ecx + 098h]
push offset aMaximumInputRe
push 0119Ah
push dword ptr [eax + 034h]
push ecx
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7afacb
loc_7afac9:
xor eax, eax
loc_7afacb:
ret 0Ch
.text ends
end
